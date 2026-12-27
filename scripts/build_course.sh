#!/bin/bash -e

BASEDIR=$(dirname "$(realpath "$0")")
ROOTDIR=$(realpath "$BASEDIR/..")

function usage() {
    cat <<tac
Usage: $0 [OPTION] COURSE_NAME

Build artifacts of the course with COURSE_NAME
  -o, --out FILENAME       output FILENAME without extension
  -h, --help               print this help message and exit

Examples:
  $0 practicum
  $0 -o 'Конспекты по практикуму ЭВМ' practicum
tac
}


# Parse arguments
COURSEDIR=""
FILENAME=""
MAKEOPTS=()

while [ "$1" != "" ]; do
    case $1 in
        -h|--help)
            usage
            exit 0
            ;;
        -o|--out)
            if [[ $# -lt 2 || -z "$2" || "$2" == -* ]]; then
                echo "Missing filename after $1" >&2
                exit 1
            fi
            FILENAME=$2
            shift 2
            ;;
        -*)
            echo "Unknown option $1"
            usage
            exit 1
            ;;
        *)
            if [ "$#" -ne 1 ]; then
                echo "Unexpected argument: $2" >&2
                exit 1
            fi
            if [ -f "$ROOTDIR/$1/Makefile" ]; then
                COURSEDIR=$(realpath "$ROOTDIR/$1")
                break
            else
                echo "Unknown course $1"
                usage
                exit 1
            fi
            ;;
    esac
done

if [ "$COURSEDIR" == "" ]; then
    echo "No course selected"
    usage
    exit 1
fi

if [ "$FILENAME" != "" ]; then
    # Keep the filename out of make's whitespace-separated target list.
    export COURSE_OUTPUT="${FILENAME}.pdf"
    MAKEOPTS+=(custom-pdf)
fi

# Build selected course
make -C "$COURSEDIR" "${MAKEOPTS[@]}"

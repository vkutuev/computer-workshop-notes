# Check the local image and link macros used by the course, including names with spaces.
source = ARGV.fetch(0)
root = File.dirname(source)
images = '.'
missing = false

File.foreach(source).with_index(1) do |line, number|
  images = Regexp.last_match(1).strip if line =~ /^:imagesdir:\s+(.+)$/
  line.scan(/\b(image|link)::?([^\[\n]+)\[/) do |kind, target|
    next if target.match?(%r{\A(?:[a-z]+:|//|#)}i)

    directory = kind == 'image' ? images : '.'
    path = File.join(root, directory, target.split('#', 2).first)
    next if File.file?(path)

    warn "#{source}:#{number}: missing file #{path}"
    missing = true
  end
end

exit 1 if missing

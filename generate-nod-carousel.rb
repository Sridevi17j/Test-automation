require 'fileutils'
require 'cgi'

out = File.join(__dir__, 'posts/2026-11-29-nod-personal-agent')
FileUtils.mkdir_p(out)
slides = [
  ['NOD BY N8N LABS', 'A personal agent with its own computer', 'It works in your apps and on websites, with approval checks before sensitive actions.'],
  ['WHAT IT IS', 'One agent. Real jobs.', 'Nod is a standalone app, separate from n8n. It runs on your computer and keeps working until the task is done.'],
  ['WHAT IT CAN DO', 'From your inbox to the open web', 'It can use Gmail, Calendar, Drive, Slack, connected apps, and websites. Repeating jobs can run on a schedule.'],
  ['YOUR MODEL', 'Bring the provider you already use', 'Connect OpenAI, Anthropic, Google, OpenRouter, a ChatGPT plan, or a supported local model.'],
  ['SAFETY', 'Actions stay under your control', 'Nod asks before it sends, pays, posts, or deletes when your request did not already approve the action.'],
  ['RESEARCH PREVIEW', 'Free, open source, and available now', 'Nod is Apache 2.0 software for Mac, Windows, Linux, or your own server. Expect rough edges.']
]

def wrap(text, max)
  text.split.each_with_object([]) do |word, lines|
    if lines.empty? || lines[-1].length + word.length + 1 > max
      lines << word
    else
      lines[-1] += " #{word}"
    end
  end
end

def text_lines(lines, x, y, gap, attrs)
  lines.each_with_index.map { |line, i| %(<text x="#{x}" y="#{y + i * gap}" #{attrs}>#{CGI.escapeHTML(line)}</text>) }.join("\n")
end

slides.each_with_index do |(label, title, body), i|
  n = format('%02d', i + 1)
  title_lines = wrap(title, 27)
  body_lines = wrap(body, 47)
  svg = <<~SVG
    <svg xmlns="http://www.w3.org/2000/svg" width="1080" height="1350" viewBox="0 0 1080 1350">
      <rect width="1080" height="1350" fill="#f6f5f1"/>
      <text x="90" y="100" font-family="Arial Narrow, Arial, sans-serif" font-size="30" font-weight="900" fill="#111">AI FOR 2 MINS</text>
      <text x="945" y="100" text-anchor="end" font-family="Arial, sans-serif" font-size="24" fill="#333">#{n} / 06</text>
      <line x1="90" y1="132" x2="990" y2="132" stroke="#c9c8c4" stroke-width="2"/>
      <rect x="90" y="246" width="14" height="312" fill="#f7c844"/>
      <text x="150" y="278" font-family="Arial Narrow, Arial, sans-serif" font-size="27" font-weight="800" fill="#474747">#{CGI.escapeHTML(label)}</text>
      #{text_lines(title_lines, 150, 405, 76, 'font-family="Arial Narrow, Arial, sans-serif" font-size="61" font-weight="900" fill="#090909"')}
      #{text_lines(body_lines, 150, 610 + [0, title_lines.length - 2].max * 35, 54, 'font-family="Arial, sans-serif" font-size="37" fill="#555"')}
      <line x1="90" y1="1195" x2="990" y2="1195" stroke="#c9c8c4" stroke-width="2"/>
      <text x="90" y="1246" font-family="Arial, sans-serif" font-size="22" fill="#444">NOV 29, 2026  •  AGENT RELEASE</text>
      <rect x="945" y="1224" width="45" height="11" fill="#f7c844"/>
    </svg>
  SVG
  File.write(File.join(out, "slide-#{n}.svg"), svg)
end

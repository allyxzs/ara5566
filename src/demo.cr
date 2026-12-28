# Command-line demo for ARA 5566 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5566"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5566.summary(lang)
puts Ara5566.privacy_note(lang)
puts
puts "== Ideas =="
Ara5566::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5566.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5566.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5566.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5566::Task.new("venue", true), Ara5566::Task.new("cake")]
guests = [Ara5566::Guest.new("Ana", 1, true), Ara5566::Guest.new("Bob", 1)]
moments = [Ara5566::Moment.new("19:00", "arrival"), Ara5566::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5566.tasks_done(tasks)}/#{tasks.size} (#{Ara5566.progress(Ara5566.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5566.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5566.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5566.budget_share(195.5, guests.size)}"
puts Ara5566.retrospective(moments, lang)
puts Ara5566.welcome("Allyson", lang)

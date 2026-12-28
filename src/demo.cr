# Command-line demo for ARA 5611 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5611"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5611.summary(lang)
puts Ara5611.privacy_note(lang)
puts
puts "== Ideas =="
Ara5611::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5611.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5611.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5611.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5611::Task.new("venue", true), Ara5611::Task.new("cake")]
guests = [Ara5611::Guest.new("Ana", 1, true), Ara5611::Guest.new("Bob", 1)]
moments = [Ara5611::Moment.new("19:00", "arrival"), Ara5611::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5611.tasks_done(tasks)}/#{tasks.size} (#{Ara5611.progress(Ara5611.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5611.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5611.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5611.budget_share(195.5, guests.size)}"
puts Ara5611.retrospective(moments, lang)
puts Ara5611.welcome("Allyson", lang)

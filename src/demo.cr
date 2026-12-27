# Command-line demo for ARA 5220 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5220"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5220.summary(lang)
puts Ara5220.privacy_note(lang)
puts
puts "== Ideas =="
Ara5220::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5220.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5220.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5220.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5220::Task.new("venue", true), Ara5220::Task.new("cake")]
guests = [Ara5220::Guest.new("Ana", 1, true), Ara5220::Guest.new("Bob", 1)]
moments = [Ara5220::Moment.new("19:00", "arrival"), Ara5220::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5220.tasks_done(tasks)}/#{tasks.size} (#{Ara5220.progress(Ara5220.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5220.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5220.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5220.budget_share(195.5, guests.size)}"
puts Ara5220.retrospective(moments, lang)
puts Ara5220.welcome("Allyson", lang)

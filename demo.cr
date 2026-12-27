# Command-line demo for ARA 5337 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5337"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5337.summary(lang)
puts Ara5337.privacy_note(lang)
puts
puts "== Ideas =="
Ara5337::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5337.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5337.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5337.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5337::Task.new("venue", true), Ara5337::Task.new("cake")]
guests = [Ara5337::Guest.new("Ana", 1, true), Ara5337::Guest.new("Bob", 1)]
moments = [Ara5337::Moment.new("19:00", "arrival"), Ara5337::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5337.tasks_done(tasks)}/#{tasks.size} (#{Ara5337.progress(Ara5337.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5337.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5337.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5337.budget_share(195.5, guests.size)}"
puts Ara5337.retrospective(moments, lang)
puts Ara5337.welcome("Allyson", lang)

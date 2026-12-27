# Command-line demo for ARA 5332 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5332"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5332.summary(lang)
puts Ara5332.privacy_note(lang)
puts
puts "== Ideas =="
Ara5332::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5332.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5332.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5332.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5332::Task.new("venue", true), Ara5332::Task.new("cake")]
guests = [Ara5332::Guest.new("Ana", 1, true), Ara5332::Guest.new("Bob", 1)]
moments = [Ara5332::Moment.new("19:00", "arrival"), Ara5332::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5332.tasks_done(tasks)}/#{tasks.size} (#{Ara5332.progress(Ara5332.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5332.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5332.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5332.budget_share(195.5, guests.size)}"
puts Ara5332.retrospective(moments, lang)
puts Ara5332.welcome("Allyson", lang)

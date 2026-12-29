module SidneyAirportClub
  class MeetingYearPage < Jekyll::Page
    def initialize(site, year, meetings)
      @site = site
      @base = site.source
      @dir = File.join("meetings", year.to_s)
      @name = "index.html"

      process(@name)

      self.data = {
        "layout" => "meeting_year",
        "title" => "#{year} Meetings",
        "year" => year,
        "meetings" => meetings
      }
    end
  end

  class MeetingYearGenerator < Jekyll::Generator
    priority :low

    def generate(site)
      meetings = site.collections.fetch("meetings").docs

      meetings.group_by { |meeting| meeting.date.year }.sort.reverse.each do |year, year_meetings|
        site.pages << MeetingYearPage.new(site, year, year_meetings.sort_by(&:date))
      end
    end
  end
end

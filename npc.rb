class NPC
  include Coords
  attr_accessor :name, :occupation

  def initialize (name, occupation)
    self.name = name
    self.occupation = occupation
    self.char = occupation.chr.upcase
    self.class.push(self)
  end

  def info
    print self.inspect
    print "\n\r"
  end

  def move
    case rand(4)
    when 0
      self.y -= 1
    when 1
      self.x += 1
    when 2
      self.y += 1
    when 3
      self.x -= 1
    end

    self.x = 0 if self.x < 0
    self.y = 0 if self.y < 0
    self.x = (self.class.w - 1) if self.x > (self.class.w - 1)
    self.y = (self.class.h - 1) if self.y > (self.class.h - 1)
  end
end

class NPC
  include Coords
  attr_accessor :name, :occupation, :items

  def initialize (name, occupation)
    self.name = name
    self.occupation = occupation
    self.char = occupation.chr.upcase
    self.items = []
    self.class.push(self)
  end

  def info
    print self.inspect
    print "\n\r"
  end

  def think
    case self.occupation
    when 'thief'
      think_like_thief
    else
      move
    end
  end
  
  def think_like_thief
    item = look_for_item
    move_to(item) if item
    loot(item) if item && item.in_pos?(self.x, self.y)
    move unless item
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

  def move_to(target)
    if target.x > self.x
      self.x += 1
    elsif target.x < self.x
      self.x -= 1
    end
    if target.y > self.y
      self.y += 1
    elsif target.y < self.y
      self.y -= 1
    end
  end

  def look_for_item
    Item.all.each do |item|
      return item if item.in_range?(self.x, self.y, 5)
    end
    nil
  end

  def loot(item)
    self.items << item
    item.hide
  end
end

#level advanced 
clicks = 0

def track_click():
    global clicks
    clicks = clicks + 1
    return clicks

print(track_click())
print(track_click())

x = 5
y = 10

def f1():
    global x, y
    temp = x
    x = y
    y = temp
    print("In f1: x = ", x, ", y = ", y)

print("Before f1: x = ", x, ", y = ", y)
f1()
print("After f1: x = ", x, ", y = ", y)


value = 10

def process(value):
    value = value * 2
    print("Inside function:", value)
    return value

result = process(5)
print("Result:", result)
print("Global value:", value)

#Result: 10 
#Global value : 10


#Design a Python function calculate_year that takes a number of credits completed and returns the academic status based on these boundaries:

def calculate_year(credits: int) -> str:
    """determines NU year based on credits completed"""
    if credits < 32:
        return "freshman"
    elif credits < 64:
        return "sophomore"
    elif credits < 96:
        return "junior"
    else:
        return "senior"

assert(calculate_year(20)) == "freshman"
assert(calculate_year(32)) == "sophomore"
assert(calculate_year(64)) == "junior"
assert(calculate_year(100)) == "senior"


#credits < 32: freshman
#32 ≤ credits < 64: sophomore
#64 ≤ credits < 96: junior
#credits >= 96: senior
#Note: test asserts may be written without wrapping test functions.

#Design a function convert_to_usd that takes an amount of money and a currency ("EUD", "CAD", or "INR") 
#and returns the equivalent amount of US dollars (USD). Assume:

#1 EUR is 1.15 USD
#1 CAD is 0.70 USD
#1 INR is 0.01 USD
#Note: test asserts may be written without wrapping test functions.

def convert_to_usd(amount : float, currency_type: str) -> float: 
    """..."""
    if currency_type == "EUD": 
        return amount * 1.15
    elif currency_type == "CAN" : 
        return amount * 0.70
    else: 
        return amount * 0.01 
 
    assert(convert_to_usd(5.25, "EUD")) == 6.0375
    assert(convert_to_usd(1.00, "CAN")) == 0.70 


#Design a Python function list_of_squares that takes a list of number and returns a list of the squares of the numbers. 
#You must use for ... in ... loop.

def list_of_squares(numbers: list[float]) -> list[float]:
    """..."""
    result = []
    for num in numbers: 
        result = result + [num * num]
    return result 


assert list_of_squares([]) == []
assert list_of_squares([1, 2]) == [1, 4]

#Design a Python function has_positive that takes a list of number and returns true if at least one number in the list is positive, 
#false if none are. You must use for ... in ... loop.
#Note: test asserts may be written without wrapping test functions, for space.

def function_has_positive(numberys : list[float]) -> bool: 
    """..."""
    for num in numberys:
        if num > 0:
            return True
    return False

assert function_has_positive([-2, 0, 5, -1]) == True
assert function_has_positive([-5, -2, 0]) == False
assert function_has_positive([]) == False


#Design a Python function remove_consecutive that takes a list and returns a new list
#with consecutive duplicate elements reduced to single occurrences. You must use for ... in ... loop.
#Note: test asserts may be written without wrapping test functions, for space.

def remove_consecutive(items: list) -> list:
    """Returns a new list with consecutive duplicate elements reduced to single occurrences."""
    if len(items) == 0:
        return []

    result = [items[0]]
    for item in items[1:]:
        if item != result[-1]:
            result.append(item)
    return result


#Design a Python function calculate_bonus that takes years of service and performance rating, 
#and returns the bonus percentage (0-13):

#"excellent" rating: 10% base bonus
#"good" rating: 5% base bonus
#"satisfactory" rating: 2% base bonus
#"needs improvement" rating: 0% bonus
#Employees with 5+ years of service get an additional 3% bonus (added to base bonus)

#def calculate_bonus(years_of_service : int, performance_rating : str) -> float: 
   # """..."""
  #      if performance_rating == "excellent": 
  #          bonus + 10 
  #      elif performance_rating == "good": 
  #          bonus + 5
    #    elif performance_rating == "satisfactory": 
   #         bonus + 2 
    #    else: 
    #        bonus 
   #     if years_of_service >= 5: 
    #        bonus + 3  
    #    return bonus 

volume = 50

def set_volume(volume):
    volume = volume + 10
    print("Inside:", volume)

set_volume(volume)
print("Outside:", volume)

# 60
# 50    

play_count = 0

def play_song():
    global play_count
    play_count = play_count + 1
    print("Plays inside:", play_count)

play_song()
play_song()
print("Plays outside:", play_count)

# Play inside : 1
# Play inside : 2 
# Plays Outside : 2

genre = "jazz"

def show_genre():
    print("Now playing:", genre)

show_genre()
genre = "rock"
show_genre()

# Now playing : Jazz 
# Now playing : Rock 

clicks = 0

def track_click():
    global clicks
    clicks = clicks + 1
    return clicks

print(track_click())
print(track_click())


x = 5
y = 10

def f1():
    global x, y
    temp = x
    x = y
    y = temp
    print("In f1: x = ", x, ", y = ", y)

print("Before f1: x = ", x, ", y = ", y)
f1()
print("After f1: x = ", x, ", y = ", y)

value = 10

def process(value):
    value = value * 2
    print("Inside function:", value)
    return value

result = process(5)
print("Result:", result)
print("Global value:", value)


from dataclasses import dataclass
@dataclass
class Player:
    name: str
    score: int

def double_score(player):
    player.score *= 2
    return player

player1 = Player("Alex", 100)
player2 = double_score(player1)

print("player1:", player1)
print("player2:", player2)
print("Same player object?", player1 is player2)

from dataclasses import dataclass

@dataclass
class Book:
    title: str
    pages: int

def add_pages(book, extra_pages):
    book.pages += extra_pages
    return book

my_book = Book("Python Guide", 200)
updated_book = add_pages(my_book, 50)

print("my_book:", my_book)
print("updated_book:", updated_book)
print("Same object?", my_book is updated_book)

value = 10

def process(value):
    value = value * 2
    print("Inside function:", value)
    return value

result = process(5)
print("Result:", result)
print("Global value:", value)


count = 5

def add_one(count):
    count += 1
    print("Inside:", count)

result = add_one(count)
print("Result:", result)
print("Count:", count)


total = 0

def add(n):
    global total
    total = total + n
    return total

add(4)
add(6)
print(total)

word = "cat"

def shout(w):
    w = w.upper()
    print("Inside:", w)

shout(word)
print("Outside:", word)

count = 3

def h(count):
    count = count * 2
    return count + 1

def k():
    global count
    count = h(count) + count

k()
print(count)
print(h(count))
k()
print(count)


total = 5

def boost(total):
    total = total + 3
    return total * 2

def update():
    global total
    total = boost(total) - total

def reset(total):
    total = 0

update()
print(total)
print(boost(total))
reset(total)
print(total)
update()
print(total)


score = 2

def grow(score):
    score = score * 3
    return score - 1

def bump():
    global score
    score = score + grow(score)

def clear():
    global score
    temp = score
    score = 0
    return temp

bump()
print(score)
print(grow(score + 1))
saved = clear()
print(score)
print(saved)
bump()
print(score)

lives = 5

def lose(lives):
    lives = lives - 2
    return lives + 1

def hit():
    global lives
    lives = lose(lives) * 2

def heal(amount):
    global lives
    before = lives
    lives = lives + amount
    return lives - before

hit()
print(lives)
print(heal(3))
print(lives)
print(lose(lives))
hit()
print(lives)

value = 10

def process(value):
    value = value * 2
    print("Inside function:", value)
    return value

result = process(5)
print("Result:", result)
print("Global value:", value)

a = 2
b = 6

def f2():
    global a, b
    temp = a
    a = b + 1
    b = temp * 3
    print("In f2: a =", a, ", b =", b)

def f3(a, b):
    temp = a
    a = b
    b = temp
    print("In f3: a =", a, ", b =", b)

print("Start: a =", a, ", b =", b)
f2()
print("After f2: a =", a, ", b =", b)
f3(a, b)
print("After f3: a =", a, ", b =", b)

from dataclasses import dataclass

@dataclass
class Account:
    owner: str
    balance: int

def deposit(account, amount):
    account.balance += amount
    return account

def fresh_start(account):
    account = Account(account.owner, 0)
    return account

acct1 = Account("Sam", 50)
acct2 = deposit(acct1, 30)
acct3 = fresh_start(acct1)

print("acct1:", acct1)
print("acct2:", acct2)
print("acct3:", acct3)
print("acct1 is acct2?", acct1 is acct2)
print("acct1 is acct3?", acct1 is acct3)


from dataclasses import dataclass
@dataclass
class Player:
    name: str
    score: int

def double_score(player):
    player.score *= 2
    return player

player1 = Player("Alex", 100)
player2 = double_score(player1)

print("player1:", player1)
print("player2:", player2)
print("Same player object?", player1 is player2)

clicks = 0

def track_click():
    global clicks
    clicks = clicks + 1
    return clicks

print(track_click())
print(track_click())
print(clicks)


from dataclasses import dataclass
@dataclass
class Sensor:
    name: str
    temperature: float

def reset_temperature(sensor):
    sensor.temperature = 0.0
    return sensor

outdoor_sensor = Sensor("Outside", 25.5)
result = reset_temperature(outdoor_sensor)

print("outdoor_sensor:", outdoor_sensor)
print("result:", result)
print("Are they the same?", outdoor_sensor is result)


from dataclasses import dataclass
@dataclass
class Player:
    name: str
    score: int

def double_score(player):
    player.score *= 2
    return player

player1 = Player("Alex", 100)
player2 = double_score(player1)

print("player1:", player1)
print("player2:", player2)
print("Same player object?", player1 is player2)


from dataclasses import dataclass
@dataclass
class Counter:
    value: int

counter1 = Counter(10)
counter2 = counter1
counter2.value = 20 

print("counter1:", counter1)
print("counter2:", counter2)
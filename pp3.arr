use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

data Transcript:
  | no-courses
  | took(title :: String, grade :: Number, rest :: Transcript)
end

data Plan:
  | nothing-needed
  | course(title :: String, credits :: Number, needs-a :: Plan, needs-b :: Plan)
end

wedding-cakes =
  course("Wedding Cakes", 4,
    course("Layer Cakes", 3,
      course("Baking Basics", 2, nothing-needed, nothing-needed),
      course("Frosting", 2, nothing-needed, nothing-needed)),
    course("Sugar Work", 3,
      course("Candy Making", 2, nothing-needed, nothing-needed),
      nothing-needed))

so-far = took("Baking Basics", 91, took("Candy Making", 64, took("Frosting", 78, no-courses)))

fun passed(tran :: Transcript, courses :: String) -> Boolean: 
  doc: "given a transcript and a course title, the function returns whether or not this person has passed the course" 
  cases (Transcript) tran: 
    | no-courses => false 
    | took(title, grade, rest) => 
      if (title == courses) and (grade >= 70): true 
      else: 
        passed(rest, courses) 
      end 
  end 
where: 
  passed(no-courses, "Frosting") is false
  passed(so-far, "Frosting") is true
end 

fun credits-to-go(pl :: Plan, tran :: Transcript) -> Number: 
  doc: "given the two data types the function determines which course have not been passed and totals the sum" 
  cases(Plan) pl: 
    | nothing-needed => 0 
    | course(title, credit, needs-a, needs-b) => 
      if passed(tran, title) : 0 
      else: 
        credits-to-go(needs-a, tran) + credits-to-go(needs-b, tran) + credit
      end 
  end 
where: 
  credits-to-go(nothing-needed, so-far) is 0
  credits-to-go(course("Frosting", 2, nothing-needed, nothing-needed), so-far) is 0
  credits-to-go(wedding-cakes, no-courses) is 16
end 

fun semesters-to-go(pl :: Plan, tran :: Transcript) -> Number: 
  doc: "given the two data types the functions determines the minimum number of semesters they can take until they passed the plan's courses" 
  cases(Plan) pl: 
    | nothing-needed => 0 
    | course(title, credit, needs-a, needs-b) => 
      if passed(tran, title) : 0 
      else:
        num-max(semesters-to-go(needs-a, tran), semesters-to-go(needs-b, tran)) + 1 
      end 
  end 
where: 
  semesters-to-go(nothing-needed, no-courses) is 0
  semesters-to-go(wedding-cakes, no-courses) is 3
  semesters-to-go(wedding-cakes, so-far) is 3
end 

fun still-to-take(pl :: Plan, tran :: Transcript) -> List<String>: 
  doc: "given the two data types, the function orders the courses that still need to be taken in an order of how they should be taken" 
  cases(Plan) pl: 
    | nothing-needed => [list: ] 
    | course(title, credit, needs-a, needs-b) => 
      if passed(tran, title) : [list: ] 
      else: 
        still-to-take(needs-a, tran) + still-to-take(needs-b, tran) + [list: title]
      end 
  end 
where: 
  still-to-take(nothing-needed, no-courses) is [list: ]
  still-to-take(wedding-cakes, no-courses) is [list: "Baking Basics", "Frosting", "Layer Cakes", "Candy Making", "Sugar Work", "Wedding Cakes"]
end

fun ready-now(pl :: Plan, tran :: Transcript) -> List<String>: 
  doc: "..." 
  cases(Plan) pl: 
        
      

      
        
        
  
        
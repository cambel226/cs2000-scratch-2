use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

# Design a function count-internal-nodes that, given the BinTree data definition below, takes a BinTree and returns the total number of internal nodes (non-leaf nodes) in the tree
data BinTree<a>:
  | leaf(val :: a)
  | node(left :: BinTree<a>, right :: BinTree<a>)
end
    

fun count-internal-nodes<a>(bt :: BinTree<a>) -> Number: 
  doc: "given the data definition BinTree<a> this function returns the number of internal nodes (non-leaf-nodes) in the tree"
  cases(BinTree) bt: 
    | leaf(val) => 0
    | node(l, r) => 1 + count-internal-nodes(l) + count-internal-nodes(r) 
  end 
where: 
  tree = node(node(leaf(0), leaf(0)), node(node(leaf(0), leaf(0)), leaf(0)))
  count-internal-nodes(tree) is 4 
  count-internal-nodes(leaf(1)) is 0 
end 
      

#contains-val: Given a BinTree<A> and a value x, return true if any leaf holds x.
# contains-val(t4, 7) is true, contains-val(t4, 9) is false.

fun contains-val<a>(bt :: BinTree<a>, x :: a) -> Boolean: 
  doc: "given a bintree and a value it returns true or false if the leaf in the bintree contains that value" 
  cases (BinTree) bt: 
    | leaf(val) => val == x 
    | node(l, r) => contains-val(l, x) or contains-val(r, x) 
  end 
where: 
  tree = node(node(leaf(1), leaf(4)), node(node(leaf(10), leaf(14)), leaf(6))) 
  contains-val(leaf(10), 10) is true 
  contains-val(tree, 1) is true 
end 


# mirror: Return a new tree with left and right swapped at every node.
# mirror(t3) is node(leaf(3), node(leaf(2), leaf(1))).

fun mirror<a>(bt :: BinTree<a>) -> BinTree<a>: 
  doc: "given a tree the function returns a new tree with the left and right sides swapped at every node" 
  cases (BinTree) bt:
    | leaf(val) => leaf(val)  
    | node(l, r) => node(mirror(r), mirror(l))
  end 
where: 
  mirror(leaf(5)) is leaf(5)
  mirror(node(leaf(1), leaf(2))) is node(leaf(2), leaf(1))
  mirror(node(node(leaf(1), leaf(2)), leaf(3))) is node(leaf(3), node(leaf(2), leaf(1)))
   end 

# leaves-to-list: Return a List<A> of all leaf values, left to right.
# leaves-to-list(t4) is [list: 5, 2, 7, 3, 1].

fun leaves-to-list<a>(bt :: BinTree<a>) -> List<a>: 
  doc: "given a bintree it turns it into a list" 
  cases (BinTree) bt: 
    | leaf(val) => [list: val] 
    | node(l, r) => leaves-to-list(l) + leaves-to-list(r)
  end 
where: 
  leaves-to-list(node(leaf(1), leaf(2))) is [list: 1, 2] 
  leaves-to-list(leaf(0)) is [list: 0] 
end 
 

# map-leaves: Given a function f and a BinTree, return a tree with the same shape where f is applied to every leaf value.
# map-leaves(lam(x): x * 2 end, t2) is node(leaf(2), leaf(4)).

fun map-leaves<a, b>(f :: (a -> b), bt :: BinTree<a, b>) -> BinTree<b>: 
  doc: "..." 
  cases(BinTree) bt: 
    | leaf(val) => leaf(f(val))
    | node(l, r) => node(map-leaves(f, l), map-leaves(f, r))
  end 
where: 
  map-leaves(lam(x) : x + 2 end, leaf(3)) is leaf(5)
  map-leaves(lam(x) : x - 2 end, node(leaf(5), leaf(7))) is node(leaf(3), leaf(5))
    end 


#tree2 = node(leaf("a"), node(leaf("b"), leaf("c"))) 

#|fun parenthesize<a>(bt :: BinTree<a>) -> String: 
  doc: "..." 
  cases (BinTree) bt: 
    | leaf(val) => "(" + val + "" + ")"
    | node(l, r) => node(parenthesize(l), (parenthesize(r)))
  end   
where: 
 parenthesize(leaf("hello")) is "(hello)" 
parenthesize(tree2) is "(a (b c))"
   end |#

#Design a function count-internal-nodes that, given the BinTree data definition below, takes a BinTree and returns the total number of internal nodes (non-leaf nodes) in the tree

data BinTree<a>:
  | leaf(val :: a)
  | node(left :: BinTree<a>, right :: BinTree<a>)
end

fun count-internal-nodes<a>(bt :: BinTree<a>) -> Number: 
  doc: "..."
  cases(BinTree) bt: 
    | leaf(val) => total + 0 
    | node(l, r) => 1 + count-internal_nodes(l) + count-internal-nodes(r) 
  end '
  
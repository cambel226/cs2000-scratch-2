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

tree4 = node(leaf(10), node(leaf(3), leaf(45))) 

#data BinTree<a>:
#| leaf(val :: a)
# | node(left :: BinTree<a>, right :: BinTree<a>)
   #end |# 

fun count-internal-nodesy<a>(bt :: BinTree<a>) -> Number: 
  doc: "..."
  total = 0 
  cases(BinTree) bt: 
    | leaf(val) => total + 0 
    | node(l, r) => 1 + count-internal-nodesy(l) + count-internal-nodesy(r) 
  end 
where: 
  count-internal-nodesy(leaf(1)) is 0 
  count-internal-nodesy(tree4) is 2
end 

#Design a function that takes a BinTree<Number> and returns the largest leaf value.

fun tree-max<a>(bt :: BinTree<a>) -> Number: 
  doc: "given the data type which is a number this function returns the highest leaf value in the tree" 
  cases (BinTree) bt:
    | leaf(val) => (val) 
    | node(l, r) => num-max(tree-max(l), tree-max(r))
  end 
where: 
  tree-max(leaf(3)) is 3 
  tree-max(tree4) is 45 
end 


#Design a function that takes a BinTree<a> and returns its height. A leaf has height 0, and a node has height 1 more than its taller subtree.

fun Height<a>(bt :: BinTree<a>) -> Number: 
  doc: "given the data type it returns the height of the tree which is measured in the amount of nodes"  
  cases (BinTree) bt: 
    | leaf(val) => 0 
    | node(l, r) => 1 + num-max(Height(l), Height(r)) 
  end 
where: 
  Height(tree4) is 2
end 

# Design a function that takes a BinTree<a> and returns a List<a> of the leaf values in order from left to right.

fun tree-to-list<a>(bt :: BinTree<a>) -> List<a>: 
  doc: "given the data type the function returns the leaf value in order from left to right in a list" 
  cases (BinTree) bt: 
    | leaf(val) => [list: val] 
    | node(l, r) => tree-to-list(l) + tree-to-list(r)
  end 
where: 
  tree-to-list(tree4) is [list: 10, 3, 45] 
end 

# all-positive?: Design a function that takes a BinTree and returns #true only if every value in the tree is positive.

fun all-positives<a>(bt :: BinTree<a>) -> Boolean: 
  doc: "returns true if every value in the tree is positive" 
  cases(BinTree) bt: 
    | leaf(val) => val > 0
    | node(l, r) => all-positives(l) and all-positives(r) 
  end 
where: 
  all-positives(tree4) is true 
  all-positives(leaf(-1)) is false 
end 

#Design a function that takes a BinTree and returns the sum of the values in its leafs
fun sum-of-leafs<a>(bt :: BinTree<a>) -> Number: 
  doc: "..." 
  cases(BinTree) bt: 
    | leaf(val) => val 
    | node(l, r) => sum-of-leafs(l) + sum-of-leafs(r) 
  end 
where: 
  sum-of-leafs(tree4) is 58  
  sum-of-leafs(leaf(10)) is 10 
  sum-of-leafs(node(leaf(1), node(leaf(2), leaf(3)))) is 6
  sum-of-leafs(node(node(leaf(1), leaf(4)),node(leaf(-2), node(leaf(8), leaf(5))))) is 16
end 

# Design a function that takes a BinTree and returns a new BinTree with the same shape, where every value is doubled.

fun doubled<a>(bt :: BinTree<a>) -> BinTree<a>: 
  doc: "..." 
  cases(BinTree) bt: 
    | leaf(val) => 
    | node(l, r) => 
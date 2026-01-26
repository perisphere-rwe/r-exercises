# An overview of lists and data.frames: fundamental data structures in base R.


# Lists ========================================================================

# Lists are a structure that groups objects together, including other lists.
# Like vectors, lists have a length and they can be named. Unlike vectors, the
# objects can all be different types (vectors are homogeneous, while lists are
# heterogeneous).


## Creating lists ----

# The list() function is used to create lists of zero or more objects. See ?list
# for details.

# Create a list of vectors
list1 <- list(
  c("a", "b", "c"),
  c(10, -30, 42)
)

list1 # print to console
str(list1) # list structure (more informative)

# Create a named list of vectors
list2 <- list(
  "object 1" = c("a", "b", "c"),
  "object 2" = c(10, -30, 42)
)

list2 # print to console
str(list2) # names appear in the output

# Extract the names of a list
names(list2)

# Add names to an existing list
names(list1) <- c("x", "y")
names(list2) <- c("A", "B")
names(list2) # names have been updated to "A" and "B"
list2 # print list with new names

# Lists can be nested, which we will not cover here, since they are uncommon.


## List indexing ----

# [ returns a list containing one or more components of the original list.
list1[1]   # first component: a list
list1[1:2] # first two components: a list

# [[ returns a single component of the list. The following line retrieves the
# object stored as the first element of list 1, which is a character vector.
list1[[1]] # extract the first object

# Indexing can also be performed with the names, if the list is named.
list2["A"]   # first component: a list
list2[["A"]] # extract the first object (for lists, prefer this to using $)
list2$A      # extract the first object


# List length ----

# Like vectors, lists have a length.

length(list1) # length 2
length(list()) # length 0

# In the special case where a list only consists of vectors, the lengths()
# function will return an integer vector of vector lengths. This can be useful,
# but this function is not used often.
lengths(list1)


## List exercise ----

# 1) For lists, what is the difference between [ and [[?

# 2) When can $ be used to extract objects from a list?

# 3) Can a list contain any object?

# 4) What does typeof(list1) return?

# 5) What does the is.list() function return? Check the documentation.

# 6) list1 contains 2 objects, with indices 1 and 2. What happens when we try to
# access an object at index 3 or 4 (out of bounds)? How is this different from
# vectors, and what is the difference between these two lines of code?
list1[3]
list1[[3]]

# 7) list2 contains 2 objects, and it is named. If we try to access a list
# element with an invalid name, what is the result?
list2[["C"]] # list2 has names "A" and "B" only
list2$C


# data.frames ==================================================================

# A data.frame is a list with class "data.frame" where each component of the
# list is a vector, and each vector has the same length. data.frames are used to
# store tabular data, and each component of the list will appear as a column in
# the table. A data.frame also shares properties with matrices; for example, a
# data.frame has dimensions like a matrix, and elements can be accessed in the
# same way.

# NOTE: the class is an attribute of the object that determines what can be done
# with that object (the class determines what methods are available for that
# object). For example, the nrow() function works for data.frames (class
# "data.frame") and it will return the number of rows (an integer vector), but
# nrow() will return NULL when applied to a regular list (class "list").


## Creating data.frames ----

# The data.frame() function is used to create data.frames. The syntax is similar
# to creating a named list. See ?data.frame for other options.

# Create a data.frame with columns x and y. The data.frame will have 3 rows.
df1 <- data.frame(
  x = c("a", "b", "c"),
  y = c(10, -30, 42)
)

# Print to console. A data.frame has row names (by default, they will be the
# integers from 1 to the number of rows) and column names ("x" and "y", in this
# case).
df1

str(df1) # compare this to str(list1)


## Accessing columns of a data.frame ----

# A single column of a data.frame is a vector. Sometimes a column can be a list,
# but that is rare (they can be lists because lists can contain other lists, and
# a data.frame is a type of list). We can access these columns with $ or [[.

df1$x # preferred to using [[
df1$y

df1[["x"]]
df1[["y"]]
df1[[1]] # select columns using their index. Not recommended


## Coercing objects to data.frames ----

# Most objects can be turned into data.frames with the as.data.frame() function.
as.data.frame(list2)
as.data.frame(c(1, 3, 5)) # is this result surprising?


## data.frame exercises ----

# 1) How are lists and data.frames related?

# 2) How is str(df1) different from str(list1)? How are they similar?
str(df1)
str(list1)

# 3) What is the preferred way to access a column of a data.frame?

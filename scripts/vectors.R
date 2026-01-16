# An overview of vectors: one of the fundamental data structures in base R.

# HELP: to view the documentation for a function or dataset, type ? followed by
# its name in the Console (without parentheses) or use help("function_name").
# For example: ?vector and help("vector") will display the documentation for the
# vector() function.


# Vectors ======================================================================

# Vectors are 1-dimensional collections of data of the same type (i.e., they are
# homogeneous). The common types are "character" (strings), "double"
# (double-precision floating-point numbers), "integer", and logical (either TRUE
# or FALSE). See ?vector for details.

# Note: unlike most programming languages, there are no scalars in R. A single
# number, string, etc. will be a length 1 vector.

## Creating vectors ----
vec_char <- c("a", "b", "c", "d") # character vector

vec_dbl <- c(-10.6, 4.8, 23) # double vector

# A length 1 integer vector (the "L" stands for "long integer"). Note that
# without the "L", the 100 will be a double.
vec_int <- 100L
# vec_int <- as.integer(100) # alternative to the line above

vec_lgl <- c(TRUE, FALSE, TRUE, TRUE, FALSE) # logical vector
# TRUE and FALSE are reserved words. See ?logical for details.

# NOTE: c() is a function that "combines" or "concatenates" two or more vectors
# or lists into one. See ?c for details.

# The vector() function can also be used to create vectors of any type and
# length. This can be useful in some situations, but it is rare. Other functions
# like character(), double(), integer(), and logical() can do the same thing,
# though they are similarly rare.
vector(mode = "character", length = 3L) # all "" (empty strings)
vector(mode = "double", length = 3L)    # all 0 (doubles)
vector(mode = "integer", length = 3L)   # all 0 (integers)
vector(mode = "logical", length = 3L)   # all FALSE

# Printing vectors to the console
print(vec_char)
vec_char # this is the same as print(vec_char)
vec_dbl
vec_int
vec_lgl


## Properties of vectors ----

# Type: the data type
typeof(vec_char) # "character"
typeof(vec_dbl) # "double"

# Length: the number of elements in the vector (0 or greater)
length(vec_char) # 4 elements

length(vec_int) # 1 element

# Create an empty logical vector and check its length
length(vector(mode = "logical", length = 0)) # 0 elements (length 0 vector)

# Attributes: arbitrary metadata associated with the vector. Names (covered
# below) is one example. By default, vectors do not have attributes.
attributes(vec_dbl) # NULL (no attributes)


## Accessing vector elements ----

# One or more elements of a vector can be accessed with the [ operator, which
# accepts a vector of indices (see ?`[`). In general, the [ operator should be
# preferred to access vector elements, since it is clearer to other programmers.

vec_char[1] # get the first element of the character vector
vec_lgl[c(2, 4)] # get the second and fourth element of the logical vector

# Create a new vector by subsetting vec_dbl
vec_dbl_2 <- vec_dbl[2:3] # select elements 2 through 3
vec_dbl_2

# Create a new vector by removing elements
vec_dbl_3 <- vec_dbl[-c(1, 3)] # remove elements 1 and 3
vec_dbl_3


## Other useful vector functions ----

# Show details about the vector, including any attributes
str(vec_dbl)

# Show first elements of a vector (first 6, by default)
head(1:10)

# Show last elements of a vector (last 6, by default)
tail(1:10)


## Vector names ----

# A vector can have an optional "names" attribute, which is a character vector
# of the same length. The names can be used to select or modify elements of the
# vector. By default, the names are NULL (see ?NULL).

# Get names
names(vec_dbl) # NULL

# Set names
names(vec_dbl) <- c("name1", "name2", "name3")
vec_dbl
names(vec_dbl) # character vector of names
attributes(vec_dbl) # names now appear as attributes

# Access elements by name
vec_dbl["name3"] # select a single element
vec_dbl[["name3"]] # select a single element and drop names
vec_dbl[c("name1", "name2")] # select multiple elements


# Modify elements by name
vec_dbl["name1"] <- 42
vec_dbl # the first element is now 42

# Remove names
names(vec_dbl) <- NULL


## Missing values ----

# Values can be missing or "not available" (NA). The function is.na() can
# identify missing values.

vec_NA <- vec_dbl # create a new vector by first copying vec_dbl
vec_NA[2] <- NA # set the second element to NA
vec_NA

is.na(vec_NA) # FALSE, TRUE, FALSE


## Type coercion ----

# The type of a vector can be modified in various ways. Typically, the functions
# as.character(), as.numeric(), as.integer(), and as.logical() are used.

as.character(vec_lgl) # "TRUE" or "FALSE"
as.integer(vec_lgl) # 1 or 0 (integers)
as.numeric(vec_lgl) # 1 or 0 (doubles)
as.numeric("1") # 1 (double)
as.numeric(vec_char) # coercion may fail and return NA's


## Factors ----

# Factor vectors are a way to store categorical data, and they are very common.
# In R, factors are stored as integers from 1 to the number of unique
# categories. Each number is associated with a "level", which is a character
# string. In addition to the "levels" attribute, factor vectors have their
# "class" attribute set to "factor". See ?factor for additional details.

# Create a factor
vec_fct <- factor(x = c("a", "b", "b", "a"))
vec_fct # appears to show a character vector with levels below it

str(vec_fct) # more descriptive than printing; shows elements as integers

typeof(vec_fct) # integer

as.integer(vec_fct) # extracts underlying integer representation

as.character(vec_fct) # convert factor to character vector

attributes(vec_fct) # levels and class attributes

# Access levels
levels(vec_fct) # character vector of unique categories (order matters)

# Modify labels
vec_fct2 <- factor(
  x = vec_fct,
  levels = c("a", "b"),
  labels = c("level 1", "level 2")
)

vec_fct2

# The function as.factor() will coerce a vector to a factor. The levels will be
# the unique categories sorted in alphabetic order. To control the order of the
# levels, use factor() instead with the optional levels parameter.
as.factor(vec_char)
as.factor(vec_dbl)


## Vector exercises ----

# 1) For vectors, what is the difference between [] and [[]]?

# 2a) What happens when you try to run the following code? vec_dbl[[1:2]]

# 2b) How would you fix the code in exercise 2a to select the first two elements
# of vec_dbl?

# 3) What happens when two vectors of different types are combined? Try
# combining vec_dbl and vec_lgl. Also combine vec_int and vec_lgl. Hint: use the
# typeof() function, and read the Details section of the documentation for c().

# 4) Vector vec_dbl has 3 elements with indices 1, 2, and 3. What happens if you
# try to access an element at index 4 or 5 (beyond the length of the vector)?
vec_dbl[4]
vec_dbl[[4]]

# 5) What are the 3 properties of vectors?


## Further reading ----

# Sections 3.1 to 3.3.2 of the Advanced R book
# (https://adv-r.hadley.nz/index.html).

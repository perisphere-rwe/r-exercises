# An overview of matrices: a fundamental data structure in base R.

# Matrices =====================================================================

# A matrix is a two-dimensional vector. A matrix can be created with the
# matrix() function, or by setting the "dim" attribute of a vector. See ?matrix
# for details.

# NOTE: While matrices are incredibly powerful structures that are used
# extensively by statistical modeling functions, they are unlikely to be
# encountered often in day-to-day programming.

## Creating matrices ----
mat1 <- matrix(
  data = 1:12,
  nrow = 4,
  ncol = 3
  # see ?matrix for other arguments
)

mat1

# An existing matrix can be turned into a vector and vice-versa by altering the
# dimensions attribute. To create a new matrix from a vector, use matrix(). To
# convert a matrix to a vector and save it as a new result, use as.vector().

# The dim() function returns the number of rows and columns of the matrix as a
# length 2 integer vector (or NULL if the object does not have the dimensions
# attribute).

dim(1:10) # NULL for vectors

dim(mat1) # get the dimensions of the matrix

temp <- as.vector(mat1) # convert from matrix to vector

dim(mat1) <- NULL # convert from matrix to vector
mat1

temp <- as.matrix(mat1)

dim(mat1) <- c(4, 3) # convert vector back to matrix (4 rows, 3 columns)
mat1


## Accessing matrix elements ----

# Elements of a matrix are typically accessed by using row and column indexing:
mat1[1, 2] # get element in row 1, column 2
mat1[3, 1] # get element in row 3, column 1

# Access entire rows
mat1[1, ] # this will return a vector
mat1[1, , drop = FALSE] # this will return a single-row matrix
mat1[1:2, ] # this will return a matrix of the first two rows

# Access entire columns
mat1[, 1] # returns a vector
mat1[, 1, drop = FALSE] # returns a single-column matrix


## Get and set row and column names ----

# Currently, mat1 does not have row or column names (they are NULL)
rownames(mat1) # NULL
colnames(mat1) # NULL
dimnames(mat1) # NULL (row and column names, a list)

# Set rownames (similarly, use colnames() to set column names, or dimnames() to
# set both row and column names at once)
rownames(mat1) <- c("row1", "row2", "row3", "row4")
colnames(mat1) <- c("col1", "col2", "col3")

mat1 # matrix with row and column names

# Elements of a matrix can also be accessed with row and column names in the
# same way as indices. For example:
mat1[, "col1"]
mat1["row1", "col2"] # names are dropped


## Matrix exercises ----

# 1) What are the 2 numbers that dim() returns (order matters)?

# 2) What is the main difference between a vector and a matrix?

# 3) When using [ to select a single row or column of a matrix, what does
#    drop = FALSE do?

# 4) What happens when executing the line below? How would you fix this to
# select "col1" from the matrix?
mat1["col1", ]


# Arrays =======================================================================

# Arrays are n-dimensional vectors, and they are rarer than matrices, so they
# will not be covered here. See ?array for details.

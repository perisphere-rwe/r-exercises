# Common Errors in R

This is a list of some of the more common error messages that may be
encountered.

### "Subscript out of bounds"

Occurs when trying to access rows or columns of a matrix that do not exist. For
example, if you have a matrix with 2 columns and try to access column 3. This is
NOT an error for vectors or when accessing rows of data.frame objects. It is also not an error when using a 

```R
# Error ----
m <- matrix(1:4, nrow = 2L, ncol = 2L)
m[3, ] # row 3 does not exist
m[, 3] # column 3 does not exist

# No error ----
# Matrix m has 4 elements. Using a single index to access elements out of bounds
# will return a vector of NA's.
m[5] # returns NA
m[c(10, 99)] # returns c(NA, NA)

vec <- 1:4
vec[5] # returns NA

df1 <- data.frame(x = 1:3) # one column
df1[4, ] # returns NA

df2 <- data.frame(x = 1:3, y = 4:6) # multiple columns
df2[4, ] # returns a data.frame of NA's
```

### "Undefined columns selected"

Occurs when attempting to select columns from a data.frame that do not exist.
For example, when trying to access column 2 of a 1-column data.frame.

```R
# Error ----
df3 <- data.frame(x = 1:3)
df3[, 2] # column 2 does not exist
```

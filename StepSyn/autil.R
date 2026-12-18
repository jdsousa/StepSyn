##############################################################################################
###  StepSyn 2.0. Various mathematical, statistical and other utilitary functions.
##############################################################################################
#
#   Copyright (C) 2026 by João Dinis Sousa
# 
#   Author: João Dinis Sousa
#   Contact: joao.sousa@kuleuven.be, j.d.sousa@sapo.pt, +351 919950643
#
#   The author is indebted to Professor Viktor Müller for having written a simulator that was the precursor
#   of the present one, and to Professor Pieter Libin for having contributed with the mathematical calculations
#   necessary to calibrate crucial parameters used in it. The author is further indebted to both of them and
#   to Professor Anne-Mieke Vandamme for critical contributions to the algorithms used in the simulator and
#   to the joint articles that describe it. The author gratefully acknowledges the contribution of Professor
#   Anne Buvé for having shared unpublished behavioural tables used in StepSyn 2.0.
#
#   This file is part of StepSyn 2.0. StepSyn 2.0 is free software: you can redistribute it and/or modify it
#   under the terms of the GNU General Public License as published by the Free Software Foundation, either
#   version 3 of the License, or (at your option) any later version.
#
#   This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the
#   implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License
#   for more details.
#
#   You should have received a copy of the GNU General Public License along with this program. If not, see
#   https://www.gnu.org/licenses/.
#
#   SPDX-Licence-Identifier: GPL-3.0-or-later
#
#-------------------------------------------------------------------------------------------------- width 112 ok
#-------10--------20--------30--------40--------50--------60--------70--------80--------90-------100-------110--



# Function: exact.sample.one takes a vector and samples exactly one of its members. The difference from
# sample(x,1) is that if x has length 1, then sample() expands it to the vector 1:x (this is an unacceptable
# conception error of R), while exact.sample.one just returns x in this case. The input vector doesn't need
# to be integer.

exact.sample.one <- function( x )
{
  if (length(x) == 1) {
    res <- x
  } else {
    res <- sample( x, 1 )
  }
}



# This function takes a sample with replace=TRUE or FALSE. The difference from sample(x,n,replace=T/F) is
# that if x has length 1, then sample() expands it to the vector 1:x (this is an unacceptable conception
# error of R), while exact.sample just returns x repeated n times in this case. The input vector doesn't
# need to be integer.

exact.sample <- function( x, n, repl )
{
  if (length(x) == 1) {
    res <- rep( x, n )
  } else {
    res <- sample( x, n, replace=repl )
  }
}



# Like the above, but with an additional vector of probabilities. The input vector doesn't need to be integer.

exact.sample.probs <- function( x, n, repl, probs )
{
  if (length(x) == 1) {
    res <- rep( x, n )
  } else {
    res <- sample( x, n, replace=repl, prob=probs )
  }
}


# This gets a suitable integer number as a proportion of an input integer number, with optional use of
# rbinom(). It is better to use rbinom() with small samples.

integer.proportion.round.rbinom <- function( n.set, prop, use.rbinom )
{
  if ( use.rbinom ) {
    # Ex: n.set=100, prop=0.65, many calls of this function will get many res averaging 65; this
    # applies to small probabilities and small samples as well; for ex, prop=0.001 and n.set=3,
    # called many times, will have res ~= 1/1000 of total sample.
    res <- rbinom( 1, n.set, prop )
  } else {
    # The previous example here would lead always to res=0.
    res <- round( n.set * prop )
  }
}



# This returns a vector with the length, mean, and standard deviation of the input vector.

lemesd <- function( x )
{
  stat <- c( length(x), mean(x), sd(x) )
  
  stat
}


# This function replaces all the zeros and NA in a vector with a given value (ideal before logarithmic
# plotting). The parameter replace.value can also be NA, adequate for logarithmic plots in which we
# want to prevent any kind of plotting of zero values.

with.replaced.zeros <- function( x, replace.value )
{
  x2 <- x
  
  x2[ (x2 == 0) | ( is.na(x2) ) ] <- replace.value
  
  x2
}



# This function uses a numeric prevalence or incidence vector (in %, range 0:100), and transforms it in
# an integer vector with prevalences multiplied by 10^5. E.g., 99.5 will become 9950000. The advantage
# is that it stores it as 4-bytes integers, instead of 8-bytes numerics, useful for very large arrays.

int.prev.10.5 <- function( x )
{
  x1 <- x * 10^5
  i1 <- as.integer( round(x1) )
  i1 <- as.integer( pmax( i1, 0 ) )

  # For incidences, they can have values > 100% and so, in very extremely high incidences, multiplying
  # by 10^5 may exceed maxint = 2.147*10^9 but this should be exceedingly rare. It would only be a
  # problem for incidences of 21,470%.
  
  i1
}



# This function implements classical logit. The input must be >0 and <1 (cannot be 0 or 1).

x.logit <- function( x, error.handling.function )
{
  if ((x <= 0) || (x >= 1))  {
    error.handling.function( "autilR_01", paste("Error in x.logit; argument must be >0 and <1: ",
                                                x, sep="") )
    return(NA)
  }

  xl <- log( x / ( 1 - x ) )
  
  xl
}



# This function provides de Odds Ratio between 2 probabilities (must be >0 and <1) based on logits.

x.odds.ratio <- function( p1, p2, error.handling.function )
{
  if ((p1 <= 0) || (p1 >= 1) || (p2 <= 0) || (p2 >= 1))  {
    error.handling.function( "autilR_02", paste("Error in x.odds.ratio; arguments must be >0 and <1: ",
                                                p1, p2, sep="") )
    return(NA)
  }
  
  xo <- exp( log( p1 / ( 1 - p1 ) ) - log( p2 / ( 1 - p2 ) ) )
  
  xo
}



# This function uses a known probability p2 and a known odds ratio, and calculates a probability
# that has this odds ratio over the input probability, using logit and inverse logit.

prob.from.prob.odds.ratio <- function( p2, odds.ratio, error.handling.function )
{
  if ( ( any((p2 <= 0) | (p2 >= 1)) ) || ( any(odds.ratio <= 0) ) ) {
    error.handling.function( "autilR_03", paste("Error in prob.from.prob.odds.ratio, p2, odds.ratio: ",
                                                p2, odds.ratio, sep="") )
    return(NA)
  }
  
  alpha <- log( odds.ratio ) + log( p2 / ( 1 - p2 ) )
  ea <- exp( alpha )
  p1 <- ea / ( 1 + ea )
  
  p1
}



# This function calculates a suitable combination of 2 risk factors. The simpler is the product of
# them. Others are a bit more complicated. Importantly, the combined risk must not be lower than
# either of the input risk factors.

combined.risk.factor <- function( x1, x2, mode )
{
  # Some examples of inputs: A) 4, 3; B) 4, 1; C) 1.1, 1.2; D) 1000, 2000.
  
  # Simple product
  if (mode == 1) {
    # Exs: 12, 4, 1.32, 2000000
    combi <- x1 * x2
  }
  
  # Simple maximum
  if (mode == 2) {
    # Exs: 4, 4, 1.2, 2000000
    combi <- max( x1, x2 )
  }
  
  # Average between product and maximum
  if (mode == 3) {
    # Exs: 8, 4, 1.26, 1001000
    combi <- 0.5 * ( ( x1 * x2 ) + max( x1, x2 ) )
  } 
  
  # Subtract 1 from both, sum, and add 1; equivalent to sum and subtract 1.
  if (mode == 4) {
    # Exs: 6, 4, 1.3, 2999
    combi <- x1 + x2 - 1
  } 
  
  combi
}



# This function returns a vector with the number of occurrences each element of x has in x. The good
# solution is to use the rle() function. It doesn't work with the use of duplicated() and match() calls.
# It would be always possible with a cycle for (k in 1:n) { count[k] <- length(which(x == x[k])) },
# but that would be very time consuming.

count.occurrences <- function( x, already.sorted )
{
  # Ex. x=(11,12,13,14,15,11,13,14,11,14,11,11); can be numeric or even character values as well.
  
  lenx <- length(x)
  if (lenx == 0) return( integer(0) )
  
  if ( already.sorted ) {
    sorted.x <- x
  } else {
    sorted.x <- sort( x )
  }
  
  # Ex: sorted.x=(11,11,11,11,11,12,13,13,14,14,14,15); rle.x$values=(11,12,13,14,15);
  # rle.x.lengths=(5,1,2,3,1); This is the key!
  rle.x <- rle( sorted.x )
  
  # first.indices=(1,2,3,4,5,1,3,4,1,4,1,1)
  first.indices <- match( x, rle.x$values )
  
  # counts.x=(5,1,2,3,1,5,2,3,5,3,5,5)
  counts.x <- rle.x$lengths[first.indices]
  
  return( counts.x )
}



# This function returns either the lower case or the upper case of an alphabetic character.

char.lower.upper.case <- function( ch.in, to.lower )
{
  i.ascii <- as.numeric( charToRaw( ch.in ) )
  
  if ( to.lower ) {
    if ((i.ascii < 65) || (i.ascii > 65+26-1)) return( "*" )

    ch.out <- rawToChar( as.raw( i.ascii + 32 ) )
    
  } else {
    if ((i.ascii < 97) || (i.ascii > 97+26-1)) return( "*" )
    
    ch.out <- rawToChar( as.raw( i.ascii - 32 ) )
  }
  
  return( ch.out )
}



# This function is OBSOLETE. It is easily replaced by the sample() function as follows: 
# sample( x=vector.class, n.distrib, prob=weight.class, replace=TRUE ).
# Tests done in hivvload.R show that the sample() function called as above gives ~= results whether it is
# called once for large n.distrib, or many times for n.distrib=1. In the case of generic.distrib() there
# is some difference, although not great. Thus, it is better to use sample().
# This function implements a generic distribution of n.distrib elements, each of which may be set to any
# of the classes given by the vector.class vector, with probabilities proportional to the class weights.
# Ex: we have classes 51, 52, 53, each with a weight 1.5, 2.5, and 6.0; the weights are adjusted to
# correspond to probabilities (sum=1, so they become 0.15, 0.25, and 0.6; then we set a distribution of
# 1000 elements by the classes, meaning that aproximately 15% of the elements (choosen randomly) will have
# class 51, 25% will have class 52, and 60% will have class 53. The algorithm guarantees that all elements
# are filled in with a class, and that classes with 0 weight will always have 0 elements. The vector.class
# doesn't need to be integer, it can be also numeric, logical, or even character strings.

generic.distrib <- function( n.distrib, vector.class, weight.class, error.handling.function )
{
  distrib <- integer(0)
    
  if ( !is.function(error.handling.function) ) {
    cat( "Error in generic.distrib - 4th parameter is not a function", "\n" )
    return (distrib)
  }
  
  n.classes <- length(vector.class)
  
  if ((length(weight.class) != n.classes) || (n.classes < 2)) {
    error.handling.function( "autilR_11", paste("generic.distrib: n.classes,len(weight.class),n.distrib: ",
                                                n.classes, length(weight.class), n.distrib) )
    return (distrib)
  }
  
  if ((min(weight.class) < 0) || (max(weight.class) <= 0)) {
    error.handling.function( "autilR_12", paste("generic.distrib: min/max(weight.class): ", min(weight.class),
                                                max(weight.class)) )
    return (distrib)
  }
  
  # Ex: n.classes=5, n.distrib=100.
  number.class <- integer(n.classes)
  sum.weights <- sum(weight.class)
  
  # Obtain a vector of weights which sum=1 (akin to a probability distribution); 
  # Ex: (0.575,0.225,0.15,0.028,0.022).
  adjusted.weight.class <- weight.class / sum.weights
  
  # Ex: n.distrib=100, number.class=(57,22,15,2,2), remainder.class=(0.5,0.5,0,0.8,0.2). This algorithm
  # behaves well even for tiny n.distrib; for ex, if n.distrib=1, number.class.nume are all <1, all
  # number.class are =0, and all remainder.class are >0 <1, and thus n.missing=1.
  number.class.nume <- adjusted.weight.class * n.distrib
  number.class <- floor( number.class.nume )
  remainder.class <- number.class.nume - number.class
    
  n.missing <- n.distrib - sum(number.class)   # Ex: sum=98, n.missing=2.
  
  if (n.missing < 0) {
    error.handling.function( "autilR_13", paste("generic.distrib: n.distrib, n.missing: ",
                                                n.distrib, n.missing) )
    return (distrib)
  }
  
  # Ex: rem.not.filled=(1,2,4,5), n.not.filled=4.
  rem.not.filled <- which(remainder.class > 0)
  n.not.filled <- length(rem.not.filled)
  
  while( n.missing > 0 )
  {
    if (n.not.filled > 0) {
      # Ex: log.newly.filled=(T,F,T,T), index.newly.filled=(1,4,5).
      log.newly.filled <- as.logical( runif(n.not.filled) < remainder.class[rem.not.filled] )
      index.newly.filled <- rem.not.filled[log.newly.filled]
      
      # Ex: number.class=(58,22,15,3,3), remainder.class=(0,0.5,0,0,0).
      number.class[index.newly.filled] <- number.class[index.newly.filled] + as.integer(1)
      remainder.class[index.newly.filled] <- 0
      
      # Ex: n.missing=100, sum=101, n.missing=-1 (can happen); rem.not.filled=(2); then, jumps out of
      # the while cycle.
      n.missing <- n.distrib - sum(number.class)
      rem.not.filled <- which(remainder.class > 0)
      n.not.filled <- length(rem.not.filled)
      
    } else {  
      # This probably never happens; but if it does, we sample the n.missing from the classes randomly.
      index.newly.filled <- exact.sample.probs( 1:n.classes, n.missing, TRUE, weight.class )
      
      # Cycle is necessary because there may be repeats in index.newly.filled
      for(k in 1:length(index.newly.filled)) {
        number.class[index.newly.filled[k]] <- number.class[index.newly.filled[k]] + as.integer(1)
      }
      
      n.missing <- n.distrib - sum(number.class)
      
      if (n.missing != 0) {
        error.handling.function( "autilR_14", paste("generic.distrib: n.distrib, n.missing: ",
                                                    n.distrib, n.missing) )
        return (distrib)
      }
    }
  }
  
  # We filled too many number.class, we must decrease some
  if (n.missing < 0) {
    
    n.surplus <- -n.missing
    
    # Other implementations give errors, because they cause decrease of number.class even when it is 0.
    for(k in 1:n.surplus) {
      non.zero <- which(number.class > 0)
      len <- length(non.zero)
      
      if (len <= 0) {
        error.handling.function( "autilR_15", paste("generic.distrib: n.distrib, n.missing, len: ",
                                                    n.distrib, n.missing, len) )
        return (distrib)
      }
      
      index.to.decrease <- exact.sample.probs( non.zero, 1, FALSE, weight.class[non.zero] )
      number.class[index.to.decrease] <- number.class[index.to.decrease] - as.integer(1)
    }
  }
  
  if (sum(number.class) != n.distrib) {
    error.handling.function( "autilR_16", paste("generic.distrib: n.distrib, n.missing sum(number.class): ",
                                                n.distrib, n.missing, sum(number.class)) )
    return (distrib)
  }
  
  
  # Unfolds the distribution. Ex: vector.class=50.9,51,52..., number.class=2,3,1,... 
  # distrib=50.9,50.9,51,51,51,52,... We cannot put a as.integer() here because the vector.class can be of
  # any kind, including numerics or strings of characters.
  distrib <- rep(vector.class,number.class)
  len <- length(distrib)
  
  if (len != n.distrib) {
    error.handling.function( "autilR_17", paste("generic.distrib: len,n.distrib: ", len, n.distrib) )
    return (distrib)
  }
  
  distrib <- exact.sample( distrib, n.distrib, FALSE )    # indispensable final shuffle of the elements
  
  distrib    # returns the distribution vector (of a class = vector.class)
}



# This function generates a relative probability distribution of an integer variable varying in the 0:xmax
# range that is: 1) = 1 for the value xmin; 2) varying linearly in the range 0:xmin (slope gives the slope);
# 3) following a descending power law in the range xmin:xmax, with exponent lambda.
# The function returns a matrix with 3 columns: the 1st with the range 0:xmax, the 2nd with the relative
# probabilities of the several x, and the 3rd with the product x * relative probability.
# By regulating the slope, it's possible to make the weighted average of the x * relative probability
# close to xmin. For example, we want the preferred nr of sexual partners of males per year to average 3
# and follow a power law with lambda=2.5 (supported by studies); we set a slope=-0.03, xmin=3, xmax=30,
# and: 1) the function calculates relative probabilities such that the distribution is a power law
# excepting in the range 0:3, where it slightly drops linearly; 2) the average nr of partners of males
# is given by sum(matr[,3])/sum(matr[,2]) and is close to 3.

power.law.slope <- function( xmin, xmax, lambda, slope )
{
  matr0 <- numeric(3*(xmax+1))
  matr <- array(matr0,c(xmax+1,3))
  
  for (k in 1:(xmax+1)) { matr[k,1] <- k - 1 }
  
  matr.xmin <- xmin^(-lambda)
  
  # the peak relative probability becomes =1, the others proportional; their sum is not 1
  for (k in (xmin+1):(xmax+1)) { matr[k,2] <- ( (matr[k,1])^(-lambda) ) / matr.xmin }
  
  for (k in (xmin+1-1):1) { matr[k,2] <- matr[xmin+1,2] - slope * (matr[xmin+1,1] - matr[k,1]) }
  
  matr[,2] <- pmax( matr[,2], 0 )  # rel.probs must be all >= 0
  
  matr[,3] <- matr[,1] * matr[,2]  # weighted contributions of the various integer classes (0:xmax)
  
  matr
}



# This function generates a relative probability distribution of an integer variable varying in the 0:xmax
# range that is: 1) = input parameter freq.0 for x=0; 2) a uniform distribution for x=1:xmin-1 with all
# probabilities summing freq.1 (this will only be calculated if xmin>1); 3) following a descending power
# law for x=xmin:xmax. The function ensures that all probabilities sum up to 1. The probabilities of
# x=0:xmin-1 may be 0.

power.law.unif <- function( xmin, xmax, lambda, freq.0, freq.1 )
{
  matr0 <- numeric(3*(xmax+1))
  matr <- array(matr0,c(xmax+1,3))
  
  matr[,1] <- 0:xmax
  matr[1:(xmax+1),2] <- 0
  
  n.elems.unif <- xmin - 1            # these are the initial elements, with an uniform distribution
  
  # calculate the sum of the frequencies of the elements obbeying to the power law (xmin:xmax)
  if (n.elems.unif > 0) {
    freq.power.law.elems <- 1 - freq.0 - freq.1
  } else {
    freq.power.law.elems <- 1 - freq.0
  }
  
  # Validity checks
  if ( (xmin < 1) || (xmax < 1) || (xmax > 100) || (xmin > 100) || (xmin > xmax) || (lambda <= 0) || 
       (lambda > 10) || (freq.0 < 0) || (freq.1 < 0) || ((xmin == 1) && (freq.0 >= 1)) ||
       ((xmin > 1) && (freq.0+freq.1 >= 1)) )
    return (matr)
  
  # Power law starting at x=xmin, with exponent lambda. x=xmin corresponds to the element xmin+1 of the matrix.
  for (k in (xmin+1):(xmax+1)) { matr[k,2] <- (matr[k,1])^(-lambda) }
  
  # This normalizes the probabilities so that their sum is = freq.power.law.elems. This must exclude the
  # x < xmin elements, because we want their probabilities to obbey to the input freq.0 and freq.1. And this
  # procedure is sound because if we divide all elements of a power law by a constant, the result is still
  # a power law.
  sum.freqs.pl <- sum(matr[,2])
  matr[,2] <- matr[,2] * freq.power.law.elems / sum.freqs.pl
  
  matr[1,2] <- freq.0   # the probability of x=0 is given as input parameter
  
  # for the elements that will have a uniform probability distribution
  if (n.elems.unif > 0) matr[2:(xmin-1+1),2] <- freq.1 / n.elems.unif  

  # weighted contributions of the various integer classes (0:xmax)
  matr[,3] <- matr[,1] * matr[,2]   
  
  matr
}



# This function takes a numeric input and returns an integer such that, say, 2.24, will have a 0.24
# probability of being 3 and 1 - 0.24 probability of being 2. The input value should be >=0. 

int.from.num <- function( x.numeric )
{
  i.result <- as.integer( floor(x.numeric) )
  
  if (i.result != x.numeric) {
    x2.prob <- x.numeric - i.result
    x2.added <- as.logical( x2.prob > runif(1) )
    
    if ( x2.added ) i.result <- i.result + INTEG1
  }
  
  i.result
}



# This function takes a long numeric vector as input and returns an integer vector of the same length such
# that if an element of the input vector is, say, 2.24, the corresponding output integer has 0.24
# probability of being 3 and 1 - 0.24 probability of being 2. The input values should be >=0. If there are
# many zeros or integers as input, to set many.zeros=T will increase speed, though giving the same result,
# otherwise the function is faster with many.zeros=F.

int.from.num.distrib <- function( x.numeric, many.zeros )
{
  len <- length(x.numeric)
  
  i.result <- integer(len)

  i.result <- as.integer( floor(x.numeric) )
  
  set2.probs <- x.numeric - i.result
  
  if ( many.zeros ) {
    set2.over.0 <- which(set2.probs > 0)
  
    len2 <- length(set2.over.0)
  
    set2.added <- as.logical( set2.probs[set2.over.0] > runif(len2) )
    
    i.result[set2.over.0[set2.added]] <- i.result[set2.over.0[set2.added]] + INTEG1  
  } else {
    set2.added <- as.logical( set2.probs > runif(len) )

    i.result[set2.added] <- i.result[set2.added] + as.integer(1)
  }
  
  i.result
}



# This function simply initializes all elements of a data.frame which are either logical, integer, or
# numeric, to FALSE and 0.

initialize.data.frame.zeros <- function( df.input )
{
  n.cols <- ncol(df.input)
  n.rows <- nrow(df.input)
  
  df.result <- df.input

  if ((n.cols > 0) && (n.rows > 0)) {
    for (kk in 1:n.cols) {
      i.class <- class(df.input[,kk])
    
      if (i.class == "logical") df.result[1:n.rows,kk] <- FALSE
      if (i.class == "integer") df.result[1:n.rows,kk] <- as.integer(0)
      if (i.class == "numeric") df.result[1:n.rows,kk] <- 0
    }
  }

  return(df.result)
}



# This function simply initializes ranges within a data frame either with zeros or other values given as
# input -- for the integer and numeric columns. The logical columns are all initialized to FALSE. NA can be
# given in the other.* parameters; however, this should not be done for huge data frames because it slows
# down processing a lot.

initialize.data.frame.zeros.others <- function( df.input, range.zeros, range.others, other.inte, other.nume )
{
  n.cols <- ncol(df.input)
  n.rows <- nrow(df.input)
  
  df.result <- df.input
  
  if ((n.cols > 0) && (n.rows > 0) && (length(range.zeros) > 0)) {
    for (kk in 1:n.cols) {
      i.class <- class(df.input[,kk])
      
      if (i.class == "logical") df.result[range.zeros,kk] <- FALSE
      if (i.class == "integer") df.result[range.zeros,kk] <- as.integer(0)
      if (i.class == "numeric") df.result[range.zeros,kk] <- 0
    }
  }
  
  if ((n.cols > 0) && (n.rows > 0) && (length(range.others) > 0)) {
    for (kk in 1:n.cols) {
      i.class <- class(df.input[,kk])
      
      if (i.class == "logical") df.result[range.others,kk] <- FALSE
      if (i.class == "integer") df.result[range.others,kk] <- other.inte
      if (i.class == "numeric") df.result[range.others,kk] <- other.nume
    }
  }
  
  # Apparently, there is no over-use of memory; after assigning the input data frame to the returned data
  # frame, R deletes the df.result data frame from memory (perhaps with internal garbage collection) because
  # it is just a variable within a function. 
  return(df.result)
}



# This function expands the number of rows of an input data frame and returns the expanded version. It keeps
# the column names and can work with any number of rows. The columns should be all of any of the classes
# logical, integer, or numeric. The extra rows are initialized to FALSE and 0. It uses parsed expressions
# to do this. 
# It is problematic to use this function in huge data frames that need expansion recursively in a long loop,
# because with each expansion, R re-allocates the data frame on the top of the memory stack, causing a
# spiral of memory use (up to using 95% of memory and slowing down the computer tremendously).

expand.nrows.data.frame <- function ( df, n.additional.rows, error.handling.function, df.name )
{
  if ( !is.function(error.handling.function) ) {
    cat( "Error in expand.nrows.data.frame - 3rd parameter not a function", "\n" )
    return (df)
  }
  
  if ( !is.data.frame(df) ) {
    # This function given as input does the error handling; in the current implementation it should have
    # 2 parameters, the error number and the error description
    error.handling.function( "autilR_31", paste("expand.nrows.data.frame:", df.name, " - not a data.frame") )
    return (df)
  }
  
  if (n.additional.rows < 1) {
    error.handling.function( "autilR_32", paste("expand.nrows.data.frame:", df.name,
                                                " - no new additional rows asked") )
    return (df)
  }
  
  new.chunk.logical <- logical(n.additional.rows)
  new.chunk.logical[1:n.additional.rows] <- FALSE
  new.chunk.numeric <- numeric(n.additional.rows)
  new.chunk.numeric[1:n.additional.rows] <- 0
  
  # It is necessary to use "as.integer(0)" and not just "0" here, otherwise R transforms the integer
  # vector into a numeric (this is an unacceptable conception error in R), and later a column of the
  # output d.frame will become numeric instead of integer, and the sampling tests in the end will give
  # error messages.
  new.chunk.integer <- integer(n.additional.rows)
  new.chunk.integer[1:n.additional.rows] <- as.integer(0)
  
  n.columns <- ncol(df)
  n.rows.start <- nrow(df)
  colnames.df <- colnames(df)
  
  # Samples from the input data frame to control for errors
  sample.col.1 <- exact.sample(1:n.columns,1,FALSE)
  sample.col.2 <- exact.sample(1:n.columns,1,FALSE)
  sample.rows.1 <- exact.sample(1:n.rows.start,50,TRUE)
  sample.rows.2 <- exact.sample(1:n.rows.start,50,TRUE)
  sample.1 <- df[sample.rows.1,sample.col.1]
  sample.2 <- df[sample.rows.2,sample.col.2]
  
  str.vector.creation <- character(0)            # expression that will create a column vector
  str.vector.concat <- character(0)              # expression that will concatenate a column vector
  str.df.creation <- "df.result <- data.frame("  # expression that will create the output data frame
  str.class <- list("logical","integer","numeric")
  
  for (i in 1:n.columns) {
    i.class <- class(df[,i])
    if (i.class == "logical") ic.class <- 1
    if (i.class == "integer") ic.class <- 2
    if (i.class == "numeric") ic.class <- 3
    
    if ((i.class != "logical") && (i.class != "integer") && (i.class != "numeric")) {
      error.handling.function( "autilR_33", paste("expand.nrows.data.frame:", df.name,
                                                  " - column of wrong class", i, i.class) )
      return (df)
    }
    
    # Set a string to create a vector. Ex: "col1 <- logical(0)"
    str.vector.creation <- paste( "col",as.character(i)," <- ",str.class[ic.class],"(0)",sep="" )
    
    # Create an object of class expression (<above string>)
    creation.expression <- parse( text=str.vector.creation )
    
    # Evaluate that expression, and so create the col1 vector
    eval( creation.expression )
    
    # Set a string to concatenate the created vector as an expanded a column of the data.frame.
    # Ex: "col1 <- c(df[,i],new.chunk.logical)"
    str.vector.concat <- paste( "col", as.character(i), " <- c(df[,i],new.chunk.", str.class[ic.class],
                                ")", sep="" )
    
    # Create an object of class expression (<above string>)
    concat.expression <- parse( text=str.vector.concat )
    
    # Evaluate that expression, and so concatenates the col1 vector the with the expanded column of df
    eval( concat.expression )
    
    # Build the string that will be used to create the output data frame
    str.df.creation <- paste( str.df.creation,"col",as.character(i),sep="" )
    if (i < n.columns) {
      str.df.creation <- paste( str.df.creation,",",sep="" )
    } else {
      str.df.creation <- paste( str.df.creation,")",sep="" )
    }
  }
  
  # Creates the df. The instruction will be ""df.result <- data.frame(col1,col2,...)".
  creation.df.expression <- parse( text=str.df.creation )
  eval( creation.df.expression )

  # Set the column names as = as in the input data frame
  colnames(df.result) <- colnames.df
  
  n.cols.final <- ncol(df.result)
  n.rows.final <- nrow(df.result)
  
  if (n.cols.final != n.columns) {
    error.handling.function( "autilR_34", paste("expand.nrows.data.frame:", df.name, " - n.cols.ini/fin",
                                                n.columns, n.cols.final) )
  }
  
  if (n.rows.final != n.rows.start + n.additional.rows) {
    error.handling.function( "autilR_35", paste("expand.nrows.data.frame:", df.name, " - n.rows.ini/fin",
                                                n.rows.start, n.rows.final) )
  }
  
  sample.1.result <- df.result[sample.rows.1,sample.col.1]
  sample.2.result <- df.result[sample.rows.2,sample.col.2]
  
  if ( !identical(sample.1,sample.1.result) ) {
    error.handling.function( "autilR_36", paste("expand.nrows.data.frame:", df.name, " - sample.1 changed") )
  }
  
  if ( !identical(sample.2,sample.2.result) ) {
    error.handling.function( "autilR_37", paste("expand.nrows.data.frame:", df.name, " - sample.2 changed") )
  }
  
  df.result
}



# This function implements an adapted smooth step function. x should be a vector of successive integers
# containing 1 (e.g., -5:7). xs is the value of x (ex: number of current sexual partners) for which the
# smoothstep function ceases to apply and is replaced by a saturation level; ys is the saturation level
# (ex: number of sex acts/week); y1 is the level attained for x=1. The smoothstep function will be
# applied between x=xl and x=xs. For x>xs the level is ys and for x<xl the level is aa.

smoothstep.adapted <- function ( x, xs, y1, ys )
{
  len <- length(x)
  ssa <- numeric(len)
  
  bb <- 2 * ( ys - y1 )        # multiplier of the basic smoothstep function
  aa <- ys - bb                # constant to add to the basic smoothstep function
  cc <- 1 / ( 2 * ( xs -1 ) )
  dd <- ( xs/2 - 1 ) / ( xs - 1 )
  xl <- 2 - xs                 # lower x value for which the basic smoothstep function is calculated
  
  saturated.indices <- which(x > xs)
  low.indices <- which(x < xl)
  
  # This formula is adapted from the formula ss = 3x^2 - 2x^3 described in Wikipedia.
  ssa <- aa + bb * ( 3 * (cc*x + dd)^2 - 2 * (cc*x + dd)^3 )
  ssa[low.indices] <- aa
  ssa[saturated.indices] <- ys
  
  ssa
}



# This function calculates the expected error of the mean of a set of values (vector x). This is only
# valid if x is approximately normally distributed. It returns a vector with the mean, lower, and
# upper 95% confidence intervals. 

conf.int.of.mean.normal <- function( x )
{
  result.m.ci <- numeric(3)
  
  wnna <- which( !is.na(x) )
  x.nonna <- x[wnna]
  length.x <- length(x.nonna)
  if (length.x <= 0) return(0)
  
  mean.x <- mean(x.nonna)
  sd.x <- sd(x.nonna)
  
  m.error <- qnorm(0.975) * sd.x / sqrt(length.x)
  
  result.m.ci <- c( mean.x, mean.x-m.error, mean.x+m.error )
  
  return( result.m.ci )
}



# This function calculates the expected error of the mean of a set of values (vector x) using the
# Bootstrap method. It returns a vector with the mean, lower, and upper 95% confidence intervals.
# It requires "library(boot)". 

conf.int.of.mean.bootstrap <- function( xx, type )
{
  result.m.ci <- numeric(3)
  
  boot.mean.stats <- boot( xx, function(x,i) mean(x[i]), R=1000 )
  
  m.boot <- mean(boot.mean.stats$t[,1])
  
  # Call the boot.ci function to get the confidence intervals of the mean.
  boot.mean.ci <- boot.ci( boot.mean.stats, conf=0.95, type = c("norm", "basic", "perc") )
  
  if (type == "norm")
    result.m.ci <- c( m.boot, boot.mean.ci$normal[1,2], boot.mean.ci$normal[1,3] )
  
  if (type == "basic")
    result.m.ci <- c( m.boot, boot.mean.ci$basic[1,4], boot.mean.ci$basic[1,5] )
  
  return(result.m.ci)
}



# This function generates a string with 2 lines, appropriate for a X-label of an histogram. It may
# show mean and SD, or median and IQR, or median and 5-95% range.

get.str.xlabel.histogram <- function( data.vector, var.mode, str.qual1, n.digits.1, n.digits.2,
                                      is.time, x.steps.per.year )
{
  str.xl <- ""
  
  if (x.steps.per.year == 52) {
    str.step <- "w"
  } else {
    str.step <- "d"
  }
  
  if (var.mode == 2) {
    x.probs <- c(0.25,0.5,0.75)     # interquartile range
    str.iqr <- "IQR"
  }
    
  if (var.mode == 3) {
    x.probs <- c(0.05,0.5,0.95)     # 5% and 95% quantiles
    str.iqr <- "IQ595R"
  } 
  
  # Print mean and SD in two lines
  if (var.mode == 1) {
    data.mean <- mean( data.vector, na.rm=TRUE )
    data.mean.2 <- round( data.mean, digits=n.digits.1 )
    data.sd <- round( sd( data.vector, na.rm=TRUE ), digits=n.digits.1 )
    
    if ( is.time ) {
      data.mean.y <- round( data.mean / x.steps.per.year, digits=n.digits.2 )
      
      str.xl <- paste( "Mean=", data.mean.2, str.step, ", =", data.mean.y, "y,\n",
                       "SD=", data.sd, sep="")
    } else {
      str.xl <- paste( "Mean=", data.mean.2, " ", str.qual1, ",\n", "SD=", data.sd, sep="")  
    }
  }
  
  # Print median and either IQR or 5% and 95% quantiles range
  if ((var.mode == 2) || (var.mode == 3)) {
    quants <- quantile( data.vector, probs=x.probs, na.rm=TRUE )
    
    data.median <- quants[2]
    data.median.2 <- round( data.median, digits=n.digits.1 )
    data.iqr1 <- round( quants[1], digits=n.digits.1 )
    data.iqr2 <- round( quants[3], digits=n.digits.1 )
    
    if ( is.time ) {
      data.median.y <- round( data.median / x.steps.per.year, digits=n.digits.2 )
      
      str.xl <- paste( "Median=", data.median.2, str.step, ", =", data.median.y, "y,\n",
                       str.iqr, "=(", data.iqr1, "-", data.iqr2, ")", sep="" )
    } else {
      str.xl <- paste( "Median=", data.median.2, " ", str.qual1, ",\n", 
                       str.iqr, "=(", data.iqr1, "-", data.iqr2, ")", sep="" )
    }
  }
  
  str.xl
}



# This function determines a cell in a matrix that has a value corresponding to the input value.to.match
# (can be NA). If several cells match the value, it chooses the cell with the shortest diagonal distance
# to a given cell defined as a pole. The pole can be customized or one of the corners
# (pole.type="topleft", etc). matr is a bidimensional matrix of Nr * Nc cells.

match.in.matrix <- function( matr, value.to.match, pole.type, pole.custom )
{
  cell.not.found <- c(0,0)
  n.row.m <- nrow(matr)
  n.col.m <- ncol(matr)
  
  if ((n.row.m < 2) || (n.col.m < 2)) return( cell.not.found )
  
  # This which returns a Noc * 2 matrix, for the Noc occurrences in matr that match the input value.
  # Each row is an occurrence, and the columns 1 and 2 are the row and column of the found matching
  # matr cells. It will be easy to extend this to other checks (i.e., between a range instead of
  # equal, etc).
  if ( is.na(value.to.match) ) {
    matches.matr <- which( is.na(matr), arr.ind=TRUE )
  } else {
    matches.matr <- which( matr == value.to.match, arr.ind=TRUE )
  }
  
  n.row.matches <- nrow(matches.matr)
  
  if (n.row.matches < 1) return( cell.not.found )
  
  # Determine the coordinates of the pole to be used
  if (pole.type == "topleft") pole <- c(1,1)
  if (pole.type == "topright") pole <- c(1,n.col.m)
  if (pole.type == "bottomleft") pole <- c(n.row.m,1)
  if (pole.type == "bottomright") pole <- c(n.row.m,n.col.m)
  
  if (pole.type =="custom") {
    if ((pole.custom[1] < 1) || (pole.custom[1] > n.row.m) ||
        (pole.custom[2] < 1) || (pole.custom[2] > n.col.m)) return( cell.not.found )
    
    pole <- pole.custom
  }

  # dists.matr becomes a Noc * 2 matrix with ortogonal distances to the pole
  dists.matr <- matches.matr
  dists.matr[,1] <- abs( matches.matr[,1] - pole[1] )
  dists.matr[,2] <- abs( matches.matr[,2] - pole[2] )
  
  # dists.diagonal becomes a 1:Noc vector with diagonal distances to the pole
  dists.diagonal <- numeric(n.row.matches)
  dists.diagonal[] <- sqrt( (dists.matr[,1])^2 + (dists.matr[,2])^2 )
  
  # Chooses one of the minimal distances; these will be most often only 1, sometimes >1.
  closest.occurr <- which.min( dists.diagonal )
  
  # Returns the coordinates of the occurrence diagonally closest to the pole
  cell.found <- c( matches.matr[closest.occurr,1], matches.matr[closest.occurr,2] )
  
  return( cell.found )
}

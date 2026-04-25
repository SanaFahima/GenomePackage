#' Genome Class
#'
#' A class to store genome information
#'
#' @slot genome_name Character name of genome
#' @slot total_chromosomes Number of chromosomes
#' @slot total_proteins Number of proteins
#' @export
setClass(
  "Genome",
  slots = list(
    genome_name = "character",
    total_chromosomes = "numeric",
    total_proteins = "numeric"
  )
)

#' Average Proteins Per Chromosome
#'
#' Calculates average number of proteins per chromosome
#'
#' @param object Genome object
#' @return Rounded average proteins per chromosome
#' @export
setGeneric(
  "avgProteinPerCh",
  function(object) standardGeneric("avgProteinPerCh")
)

#' @rdname avgProteinPerCh
#' @export
setMethod(
  "avgProteinPerCh",
  "Genome",
  function(object) {
    round(object@total_proteins / object@total_chromosomes)
  }
)

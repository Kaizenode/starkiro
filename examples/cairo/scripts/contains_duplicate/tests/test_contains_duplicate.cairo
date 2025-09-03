use contains_duplicate::contains_duplicate_naive::contains_duplicate_naive;
use contains_duplicate::contains_duplicate_optimized::{contains_duplicate_optimized, contains_duplicate_optimized_alt};

/// Comprehensive test suite for Contains Duplicate problem solutions
/// 
/// Tests both naive O(n²) and optimized O(n) approaches against the same
/// test cases to ensure consistency and correctness.
/// 
/// Test categories:
/// 1. Base cases: empty arrays, single elements
/// 2. Required examples: from problem specification
/// 3. Edge cases: large values, boundary conditions
/// 4. Stress tests: larger arrays, performance-sensitive cases

// ================================
// BASE CASES
// ================================

#[test]
fn test_empty_array_all_approaches() {
    let arr = array![];
    let span = arr.span();
    
    assert!(!contains_duplicate_naive(span));
    assert!(!contains_duplicate_optimized(span));
    assert!(!contains_duplicate_optimized_alt(span));
}

#[test]
fn test_single_element_all_approaches() {
    let arr = array![42];
    let span = arr.span();
    
    assert!(!contains_duplicate_naive(span));
    assert!(!contains_duplicate_optimized(span));
    assert!(!contains_duplicate_optimized_alt(span));
}

#[test]
fn test_two_equal_elements_all_approaches() {
    let arr = array![7, 7];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

#[test]
fn test_two_different_elements_all_approaches() {
    let arr = array![1, 2];
    let span = arr.span();
    
    assert!(!contains_duplicate_naive(span));
    assert!(!contains_duplicate_optimized(span));
    assert!(!contains_duplicate_optimized_alt(span));
}

// ================================
// REQUIRED EXAMPLES FROM SPEC
// ================================

#[test]
fn test_example_1_has_duplicate() {
    // [1,2,3,1] → true
    let arr = array![1, 2, 3, 1];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

#[test]
fn test_example_2_no_duplicates() {
    // [1,2,3,4] → false
    let arr = array![1, 2, 3, 4];
    let span = arr.span();
    
    assert!(!contains_duplicate_naive(span));
    assert!(!contains_duplicate_optimized(span));
    assert!(!contains_duplicate_optimized_alt(span));
}

#[test]
fn test_example_3_multiple_duplicates() {
    // [1,1,1,3,3,4,3,2,4,2] → true
    let arr = array![1, 1, 1, 3, 3, 4, 3, 2, 4, 2];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

// ================================
// EDGE CASES
// ================================

#[test]
fn test_duplicate_at_beginning() {
    let arr = array![5, 5, 1, 2, 3, 4];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

#[test]
fn test_duplicate_at_end() {
    let arr = array![1, 2, 3, 4, 5, 6, 7, 8, 9, 1];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

#[test]
fn test_duplicate_in_middle() {
    let arr = array![1, 2, 3, 4, 3, 5, 6];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

#[test]
fn test_all_elements_same() {
    let arr = array![9, 9, 9, 9, 9];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

#[test]
fn test_large_felt252_values() {
    // Test with large felt252 values near the limit
    let arr = array![999999999999999999, 888888888888888888, 999999999999999999];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

#[test]
fn test_zero_values() {
    let arr = array![0, 1, 2, 0];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

// ================================
// STRESS TESTS
// ================================

#[test]
fn test_no_duplicates_long_array() {
    // Longer array with no duplicates to test performance difference
    let arr = array![1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16];
    let span = arr.span();
    
    assert!(!contains_duplicate_naive(span));
    assert!(!contains_duplicate_optimized(span));
    assert!(!contains_duplicate_optimized_alt(span));
}

#[test]
fn test_duplicate_in_long_array() {
    // Longer array with duplicate at end (worst case for naive approach)
    let arr = array![1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 1];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

#[test]
fn test_consecutive_duplicates() {
    let arr = array![1, 2, 2, 3, 4];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

// ================================
// BOUNDARY AND SPECIAL CASES
// ================================

#[test]
fn test_three_elements_no_duplicate() {
    let arr = array![1, 2, 3];
    let span = arr.span();
    
    assert!(!contains_duplicate_naive(span));
    assert!(!contains_duplicate_optimized(span));
    assert!(!contains_duplicate_optimized_alt(span));
}

#[test]
fn test_three_elements_with_duplicate() {
    let arr = array![1, 2, 1];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

#[test]
fn test_pattern_break_detection() {
    // Test case where pattern might fool simple algorithms
    let arr = array![1, 2, 1, 3, 2, 4];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

#[test]
fn test_mixed_values() {
    // In Cairo, we use felt252 values which are always positive
    // This tests handling of various felt252 values
    let arr = array![100, 200, 300, 100];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}

#[test]
fn test_edge_performance_case() {
    // Test case that would be slow for naive but fast for optimized
    let arr = array![10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 10];
    let span = arr.span();
    
    assert!(contains_duplicate_naive(span));
    assert!(contains_duplicate_optimized(span));
    assert!(contains_duplicate_optimized_alt(span));
}
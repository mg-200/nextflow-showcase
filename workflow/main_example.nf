nextflow.enable.dsl=2

/*
 * Illustrative workflow structure.
 * Actual process names, tools and implementation details
 * have been replaced with generic identifiers.
 */
 
// --------- Read parameters passed from CLI ---------

params.sample  = params.sample  ?: 'DEFAULT'
params.replicate = params.replicate ?: 1

params.input = './input'
params.tools = './tools'
params.bin = './bin'

log.info "Sample  : ${params.sample}"
log.info "Replicate : ${params.replicate}"



// --------- Processes ---------


// ----- STEP_A AND STEP_B-----

// s1
process step_STEP_A {

    conda = './envs/env_STEP_A.yml'

    output:
    path "${params.sample}/${params.replicate}", emit: outSAMREP
    path "${params.sample}/${params.replicate}/STEP_A", emit: outSTEP_A

    script:
    """
    # Implementation withheld
    """
}

// s2
process step_STEP_B {

    conda = './envs/env_STEP_B.yml'
    
    input:
    path outSTEP_A
    path outSAMREP

    output:
    path "STEP_B_output1", emit: outSTEP_B_output1
    path "STEP_B_output2", emit: STEP_B_output2

    script:
    """
    # Implementation withheld
    """
}


// ----- STEP_C AND STEP_D -----

// s3
process STEP_C {

    conda = './envs/env_STEP_C.yml'

    input:
    path outSAMREP

    output:
    path "STEP_C", emit: outSTEP_C

    script:
    """
    # Implementation withheld
    """
}

// s4
process STEP_D {

    conda = './envs/env_STEP_D.yml'

    input:
    path outSAMREP
    path outSTEP_A

    output:
    path "STEP_D", emit: outSTEP_D

    script:
    """
    # Implementation withheld
    """
}


// ----- STEP E AND STEP F AND STEP G -----

// s5
process STEP_E {
    
    input:
    path outSAMREP
    path outSTEP_A

    output:
    path "STEP_E", emit: outSTEP_E

    script:
    """
    # Implementation withheld
    """
}

// s6
process STEP_F {
    
    conda = './envs/env_STEP_F.yml'
    
    input:
    path outSTEP_E
    path outSTEP_A
    path outSAMREP

    output:
    path "STEP_F", emit: STEP_F

    script:
    """
    # Implementation withheld
    """
}

// s7
process STEP_G {

    input:
    path representation_matrix_path
    path outSAMREP

    output:
    path "STEP_G", emit: STEP_G

    script:
    """
    # Implementation withheld
    """
}


// ----- STEP_H -----

// s8
process STEP_H {

    conda = './envs/env_STEP_H.yml'

    input:
    path outSTEP_C
    path outSAMREP
    path outSTEP_D

    output:
    path "STEP_H", emit: STEP_H

    script:
    """
    # Implementation withheld
    """
}


// ----- STEP_I and STEP_J -----

// s9
process STEP_I {

    conda = './envs/env_STEP_I.yml'

    input:
    path STEP_H
    path outSAMREP

    output:
    path "STEP_I", emit: outSTEP_I

    script:
    """
    # Implementation withheld
    """

}

// s10
process STEP_J {

    conda = './envs/env_STEP_J.yml'

    input:
    path outSTEP_A
    path STEP_I
    path outSAMREP

    output:
    path "STEP_J", emit: outSTEP_J

    script:
    """
    # Implementation withheld
    """
}



// --------- Workflow ---------

workflow {

    def representation_matrix_path = Channel.fromPath("${params.input}/representation_matrix.fileextension")

    s1 = step_STEP_A()

    s2 = step_STEP_B(s1.outSTEP_A, s1.outSAMREP)

    s3 = STEP_C(s1.outSAMREP)

    s4 = STEP_D(s1.outSAMREP, s3.outSTEP_C)

    s5 = STEP_E(s1.outSAMREP, s1.outSTEP_A)

    s6 = STEP_F(s5.outSTEP_E, s1.outSTEP_A, s1.outSAMREP)

    s7 = STEP_G(representation_matrix_path, s6.outSTEP_F.collect(), s1.outSAMREP)

    s8 = STEP_H(s3.outSTEP_C, s7.outSTEP_G.collect(), s1.outSAMREP, s4.outSTEP_D.collect())

    s9 = STEP_I(s8.outSTEP_H.collect(), s1.outSAMREP)

    STEP_J(s1.outSTEP_A, s9.outSTEP_I.collect(), s1.outSAMREP)
}

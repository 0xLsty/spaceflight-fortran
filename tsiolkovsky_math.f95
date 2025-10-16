PROGRAM tsiolkovsky
    IMPLICIT NONE
        REAL :: isp, m0, ln, ve, result, mf
        REAL, PARAMETER :: g0 = 9.80665
        
    PRINT *, 'Welcome to Tsiolkovsky Fortran'
    
    WRITE(*,*) 'please enter specific impulse'
    READ(*,*) isp
    
    WRITE(*,*) 'please enter initial mass (with fuel)'
    READ(*,*) m0
    
    WRITE(*,*) 'please enter final mass (without fuel)'
    READ(*,*) mf
    
    ln = m0 / mf ; ln = LOG(ln)
    ve = isp * g0
    result = ve * ln ; result = result / 1000
    
    WRITE(*,*) 'the rocket can increase the speed in km/s', result
END PROGRAM tsiolkovsky
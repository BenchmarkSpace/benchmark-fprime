module ComFprimeConfig {
    #Base ID for the ComFprime Subtopology, all components are offsets from this base ID
    constant BASE_ID = 0x03000000
    
    module QueueSizes {
        constant comQueue    = 50
    }
    
    module StackSizes {
        # FreeRTOS words. 4 Ki words = 16 KiB; the reference 64*1024 value is
        # in FreeRTOS words too, which means a 256 KiB stack - larger than
        # the whole configTOTAL_HEAP_SIZE (128 KiB) on the MAAVRIC ACB.
        constant comQueue   = 4 * 1024
    }

    module Priorities {
        constant comQueue   = 2
    }

    module CpuAffinities {
        constant comQueue   = Os.TASK_DEFAULT
    }

    # Queue configuration constants
    #
    # Sized for the MAAVRIC ACB (SAMV71Q21B, 384 KiB SRAM): the newlib heap
    # for Fw::MallocAllocator runs from _end (0x20438F98) to __ram_end__
    # (0x2045FFFC), ~159 KiB. events+tlm travel as Fw::ComBuffer
    # (506 B serialized), file as Fw::Buffer. Depths below keep the ComQueue
    # chunk at ~43 KiB and the buffer manager at ~42 KiB, leaving ~70 KiB of
    # heap for everything else.
    module QueueDepths {
        constant events      = 25
        constant tlm         = 60
        constant file        = 10
    }

    module QueuePriorities {
        constant events      = 0              
        constant tlm         = 2              
        constant file        = 1             
    }

    # Buffer management constants
    module BuffMgr {
        constant frameAccumulatorSize  = 2048     
        constant commsBuffSize         = 2048      
        constant commsFileBuffSize     = 3000      
        constant commsBuffCount        = 8       
        constant commsFileBuffCount    = 8        
        constant commsBuffMgrId        = 200      
    }
}

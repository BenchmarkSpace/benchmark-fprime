module ComFprimeConfig {
    #Base ID for the ComFprime Subtopology, all components are offsets from this base ID
    constant BASE_ID = 0x03000000
    
    module QueueSizes {
        # The F4.4 Os::Generic::PriorityQueue mallocs every component queue from
        # the newlib heap: comQueue's own FPP queue is a 50-deep, 528-byte-slot
        # allocation (26.4 KiB) that only feeds the ComQueue component's sched
        # path on this deployment - 10 is ample and frees the heap for the
        # comms buffers.
        constant comQueue    = 10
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
    # Sized for the MAAVRIC ACB (SAMV71Q21B, 384 KiB SRAM). With the file
    # subtopology resident, the newlib heap (Fw::MallocAllocator) must carry
    # the FPP queue allocations too (Os::Generic::PriorityQueue): comQueue's
    # own queue (10x528), the file components' queues (fileDownlink/fileUplink/
    # fileManager 10x~528, prmDb 2x1068), the comQueue.configure() chunk
    # (events 25 + tlm 20 as Fw::ComBuffer, file 8 as Fw::Buffer) and the
    # buffer-manager pools (2048 and 3000 byte bins). Sums to ~95 KiB of the
    # ~111 KiB arena the file stack leaves. tlm 20 = 200 ms of buffering at the
    # 100 Hz downlink tick; file bin 8 keeps SendFile chunks moving at 460800.
    module QueueDepths {
        constant events      = 25
        constant tlm         = 20
        constant file        = 6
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
        constant commsBuffCount        = 6       
        constant commsFileBuffCount    = 4        
        constant commsBuffMgrId        = 200      
    }
}

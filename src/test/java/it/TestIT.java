package it;

import org.junit.jupiter.api.Test;
import test.MyService;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class TestIT {

    @Test
    void runTest() {
        assertEquals(42, MyService.oracle());
    }

}

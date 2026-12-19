import model.TaskNotFoundException;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class TaskManagerTest {

    @Test
    void shouldInstantiateTaskManager() {
        TaskManager manager = new TaskManager();
        assertNotNull(manager);
    }

    @Test
    void shouldInstantiateTaskNotFoundException() {
        TaskNotFoundException ex = new TaskNotFoundException("Task not found");
        assertEquals("Task not found", ex.getMessage());
    }
}
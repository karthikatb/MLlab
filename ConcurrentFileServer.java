
import java.io.*;
import java.net.*;

public class ConcurrentFileServer {
    public static void main(String[] args) throws Exception {

        ServerSocket server = new ServerSocket(5000);
        System.out.println("Server started");

        while (true) {
            Socket socket = server.accept();
            System.out.println("Client connected");

            new Thread(() -> {
                try {
                    BufferedReader in = new BufferedReader(
                        new InputStreamReader(socket.getInputStream()));

                    PrintWriter out = new PrintWriter(
                        socket.getOutputStream(), true);

                    String filename = in.readLine();

                    File file = new File(filename);

                    if (file.exists()) {
                        BufferedReader fr = new BufferedReader(
                            new FileReader(file));

                        String line;
                        out.println("File Found");

                        while ((line = fr.readLine()) != null) {
                            out.println(line);
                        }

                        fr.close();
                    } else {
                        out.println("File Not Found");
                    }

                    socket.close();

                } catch (Exception e) {
                    System.out.println(e);
                }
            }).start();
        }
    }
}


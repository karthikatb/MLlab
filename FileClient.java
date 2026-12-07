
import java.io.*;
import java.net.*;
import java.util.Scanner;

public class FileClient {
    public static void main(String[] args) throws Exception {

        Socket socket = new Socket("localhost", 5000);

        Scanner sc = new Scanner(System.in);

        BufferedReader in = new BufferedReader(
            new InputStreamReader(socket.getInputStream()));

        PrintWriter out = new PrintWriter(
            socket.getOutputStream(), true);

        System.out.println("Enter filename:");
        String filename = sc.nextLine();

        out.println(filename);

        String response;

        while ((response = in.readLine()) != null) {
            System.out.println(response);
        }

        socket.close();
    }
}


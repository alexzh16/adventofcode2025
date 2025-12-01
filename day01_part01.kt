import java.io.File

fun main() {
    var p = 50
    var count = 0L

    File("input20250101.txt").forEachLine { line ->
        val d = line[0]
        val v = line.drop(1).toInt()

        repeat(v) {
            p = if (d == 'R') (p + 1) % 100 else (p + 99) % 100
            if (p == 0) count++
        }
    }

    println(count)
}

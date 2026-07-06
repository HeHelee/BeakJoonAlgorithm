const fs = require("fs");
let input = fs.readFileSync(0).toString().trim().split(' ');

a = Number(input[0]);
b = Number(input[1]);
answer = "";

for (let i = b; i >= a; i--) {
    answer += i + " ";
}
console.log(answer);
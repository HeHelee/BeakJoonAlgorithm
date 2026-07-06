const fs = require("fs");
let input = fs.readFileSync(0).toString().trim().split(' ');
let a = Number(input[0]);
let n = Number(input[1]);
let sum = a + n;

for (let i = 0; i < n; i++) {
    console.log(sum);
    sum += n;
}

const fs = require("fs");
let n = fs.readFileSync(0).toString().trim();

const result = [];

for (let i = 0; i < 8; i++) {
    result.push(n);
}
console.log(result.join(""));
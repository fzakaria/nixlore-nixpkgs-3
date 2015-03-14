From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcxxStdenv on staging uses libstdc++
Date: Sat, 14 Mar 2015 03:12:51 +0000
Message-ID: <6797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6797
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clang++ -E -x c++ - -v < /dev/null 2>&1 |grep libc++` inside a myEnvFun with libcxxStdenv in buildInputs returns nothing. Grepping for gcc instead shows libstdc++ include paths.

cc @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6797

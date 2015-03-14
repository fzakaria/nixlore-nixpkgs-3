From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang.override { stdenv = overrideCC stdenv gcc49; } uses gcc 4.8 stdlib
Date: Sat, 14 Mar 2015 03:35:04 +0000
Message-ID: <6798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6798
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To demonstrate: `clang++ -E -x c++ - -v < /dev/null |grep include/c++`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6798

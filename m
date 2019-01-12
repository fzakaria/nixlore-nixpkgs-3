From: "deepankarsharma" <deepankarsharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create compilation database for C/C++ packages
Date: Sat, 12 Jan 2019 10:44:58 +0000
Message-ID: <53832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53832
X-GitHub-Login: deepankarsharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It would be very useful for developers to have a compilation database generated for C/C++ projects since having a compilation database allows many tools (like indexing, static analysis etc) to work seamlessly. More information about compilation databases can be found at https://clang.llvm.org/docs/JSONCompilationDatabase.html 

For packages using CMake as their build system generating a compilation database is as simple as adding CMAKE_EXPORT_COMPILE_COMMANDS as a cmake flag. Other build systems (like make) can generate compilation databases as well using a tool like https://github.com/nickdiego/compiledb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53832

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of binutils dependency in cctools
Date: Sat, 09 Mar 2019 21:54:31 +0000
Message-ID: <57173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57173
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cctools shouldn't need to build binutils toolchain. Instead we should be able to just use LLVM's binary tools.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57173

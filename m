From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package dsymutil for darwin
Date: Mon, 15 Aug 2016 11:32:32 +0000
Message-ID: <17753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17753
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Up until recently, Apple didn't release public source for `dsymutil`, which is needed for proper debug builds on Darwin. 

Recently, they contributed work back upstream to llvm for a public `dsymutil`, which has now made it back out to http://opensource.apple.com/source/clang/clang-703.0.31/src/tools/dsymutil/ (and https://github.com/llvm-mirror/llvm/tree/master/tools/dsymutil). 

Once we get it working, `dsymutil` would also allow us to put debug info into a separate output from the main derivation, which would be cute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17753

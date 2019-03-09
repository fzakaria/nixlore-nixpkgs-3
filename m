From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of llvm-manpages, clang-manpages
Date: Sat, 09 Mar 2019 21:53:47 +0000
Message-ID: <57172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57172
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Man pages should be part of the derivation, not separate. The reason we have these is due to how we bootstrap Darwin. We can fix the bootstrapping to do this correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57172

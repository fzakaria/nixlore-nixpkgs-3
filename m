From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-ng (ghc 7.10): profunctors fails with oom
Date: Mon, 09 Mar 2015 09:47:47 +0000
Message-ID: <6726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6726
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

profunctors fails to compile because it gets killed by linux because it uses up too much memory (about 14gb before it got killed). This is probably related to the occasional case where compiling with -O 2 causes this. Not quite sure how to disable this with haskell-ng.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6726

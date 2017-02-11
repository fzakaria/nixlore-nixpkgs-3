From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: License on LLVM packages should be NCSA
Date: Sat, 11 Feb 2017 20:34:08 +0000
Message-ID: <22679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22679
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We currently mark LLVM packages as "BSD3", which is incorrect (and always has been), see:

http://llvm.org/docs/DeveloperPolicy.html#license

Although BSD3 is certainly not a bad approximation, I imagine this got missed across updates to how we describe licenses.  The NCSA license is already in our licenses.nix, for what it's worth.

Apologies for filing an issue instead of a PR but hopefully the change itself is trivial if it's agreed this is the right thing to do :).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22679

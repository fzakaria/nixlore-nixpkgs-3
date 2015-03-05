From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] LLVM, clang, and lldb 3.6
Date: Thu, 05 Mar 2015 05:49:13 +0000
Message-ID: <6668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6668
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang required a minor patch to fix a bug in their build scripts when operating in standalone mode, which should probably be upstreamed. My nixos machine is on the stable channel, so these haven't been tested on master yet (and I had to test without the stdenv.cc.libc business at clang.nix:20), but that aside things seem to work

I omitted lld, dragonegg, and polly as I don't use them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6668
base-commit: 55cf0151424be6a2dba0eda5459ece0840472f1a

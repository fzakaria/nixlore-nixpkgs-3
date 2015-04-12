From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: condition shadow setuid-wrappers on mutableUsers
Date: Sun, 12 Apr 2015 20:31:52 +0000
Message-ID: <7345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7345
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having junk setuid wrappers in PATH is annoying.

I don't know if there's actually a reason for installing junk setuid-wrappers here, but I'm
running with this patch and haven't noticed any problems.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7345
base-commit: 2d8cfe76a9e4f05e391d30f1654d45dee5993b8a

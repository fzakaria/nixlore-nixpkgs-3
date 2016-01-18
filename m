From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libclang: No easy way to get correct command line arguments as there is for clang.
Date: Mon, 18 Jan 2016 17:20:15 +0000
Message-ID: <12453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12453
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libclang is quite tricky to use on nix as there doesn't seem to be an easy way to get the system include directories which are supplied by clang-wrapper for clang.

A little utility program which prints the extra system includes would be very helpful in solving issues such as this: https://github.com/Rip-Rip/clang_complete/issues/469

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12453

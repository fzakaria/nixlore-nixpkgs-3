From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] torch: add expression for Torch7 the machine-learning framework
Date: Mon, 14 Mar 2016 10:15:45 +0000
Message-ID: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds support for Torch7 which is a collection of Lua packages run by luajit interpreter. Instead of using Lua infrastructure from lua-packages.nix, the hand-made Lua wrappers are used. The main reason for this - lack of luarocks support in lua-packages.nix.

To try Torch, install Torch REPL with nix-env -i trepl
There is an expression for ipython-like interface named iTorch, but it doesn't build yet, unfortunately.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13913
base-commit: 643f1d819cbacec3d17c17178c1f9a73fc4d9e26

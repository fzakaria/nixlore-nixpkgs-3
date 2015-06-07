From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: We need different flavors of qemu
Date: Sun, 07 Jun 2015 19:04:13 +0000
Message-ID: <8210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8210
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For VM tests on a headless machine, it's frustrating to have to wait for llvm -> clang -> mesa -> SDL -> qemu to build when they're completely unused. On the other hand, if someone is doing live VM work on a   "headful" machine, they'll probably want the graphics stuff.

@wkennington agrees!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8210

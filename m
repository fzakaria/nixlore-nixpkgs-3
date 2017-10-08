From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove llvm_37?
Date: Sun, 08 Oct 2017 19:09:31 +0000
Message-ID: <30229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30229
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my usual frustration with keeping a bunch of historical versions of packages around, it appears that 3.7 is actually unused in nixpkgs right now. Any harm in removing it? I need to make slightly different changes to each of the LLVM versions for a recent Darwin stdenv change I made, and coupled with the long compile times, I'm very sad at having to fix each of these versions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30229

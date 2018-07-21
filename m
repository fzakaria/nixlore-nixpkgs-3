From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hhvm doesn't build
Date: Sat, 21 Jul 2018 19:13:23 +0000
Message-ID: <43911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43911
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
hhvm doesn't build on current master.

Here's a build log: https://ptpb.pw/9W2z


### Steps to reproduce
I did a git clone of master that is on commit a8f2d1f92c955a3a4bc1dc7a4588983d9c918fc6 and then ran `nix-build -A hhvm`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43911

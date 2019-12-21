From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnunet: incorrect license
Date: Sat, 21 Dec 2019 18:50:49 +0000
Message-ID: <76145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76145
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release and git versions show gpl2+. It should be Affero GPL v3 or later.
 https://git.gnunet.org/gnunet.git/tree/README `GNUnet is free software released under the GNU Affero General Public
License (v3 or later).`

https://github.com/NixOS/nixpkgs/blob/076860e0340a5e4a909b9a710e186508b14d1c90//pkgs/applications/networking/p2p/gnunet/git.nix#L87
https://github.com/NixOS/nixpkgs/blob/ba7f38d4bbc52f8f567897615d3c4d88082d3766/pkgs/applications/networking/p2p/gnunet/default.nix#L68

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76145

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package request: hakuneko S
Date: Sun, 19 Aug 2018 13:47:08 +0000
Message-ID: <45332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45332
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The old version of hakuneko (a comic/manga reader that can fetch the books online) is currently packaged for nixos but they radically changed the software. I used to run it on windows but now I don't have it anymore so I would like to run the latest version from nixos
https://sourceforge.net/projects/hakuneko/

It is electron based so I guess like for oni https://github.com/NixOS/nixpkgs/issues/38231 it might be best to wait a bit https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-402038668

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45332

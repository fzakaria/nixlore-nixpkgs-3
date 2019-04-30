From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ld.gold fails to build on darwin
Date: Tue, 30 Apr 2019 22:19:48 +0000
Message-ID: <60546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60546
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We are getting the issue in cross-trunk where binutils fails to build gold:

https://hydra.nixos.org/build/92404069

This was also reported here:

https://www.mail-archive.com/bug-binutils@gnu.org/msg28893.html

Hopefully the patch should fix it.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60546

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix broken homepage URLs
Date: Mon, 22 Apr 2019 04:12:58 +0000
Message-ID: <60004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60004
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

repology has a nice listing of broken homepages in Nixpkgs:

https://repology.org/repository/nix_unstable/problems

I went through and fixed a few, but many more still remain. If anyone else would like to work on this, it would be greatly appreciated.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60004

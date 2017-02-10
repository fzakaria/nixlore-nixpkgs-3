From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLVM 4.0 coming soon!
Date: Fri, 10 Feb 2017 15:06:38 +0000
Message-ID: <22630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22630
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

According to the 4.0 release schedule, they're aiming to wrap up the final 4.0 in ~11 days:

Release schedule (from http://llvm.org):
> * Jan 12, 2017: Branch; RC1 soon after.
> * Feb 1: RC2 tag.
> * Feb 21: Final tag; release soon after.

I think mostly we just need to copy things over from 3.9--
in my local tree I track LLVM trunk and have been using the same expressions since before 3.9 although I'm only testing with my own use cases, not all of Nixpkgs.

Anyway, hopefully it's easy to get the RC packaged and get ahead of any potential problems before the official release is made.

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22630

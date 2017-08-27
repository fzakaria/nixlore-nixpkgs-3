From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: notion missing fonts
Date: Sun, 27 Aug 2017 02:28:07 +0000
Message-ID: <28599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28599
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to [update](https://github.com/moaxcp/nixpkgs/commit/c62645b5cd2ccd4b4abf2445da05c049fcf31f9d#diff-4986db74a9039620c613fb55f0ab55fa) the notion window manager and I'm getting [these](https://gist.github.com/moaxcp/739b6af1d713ea4b4858172011989188) font errors when I run it. How can I make these default fonts available to notion when it runs?

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
nixos 17.03.1700.51a83266d1 (Gorilla)

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.13

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28599

From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QtPass not prompting for gpg password
Date: Thu, 17 Aug 2017 09:06:25 +0000
Message-ID: <28335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28335
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Update Nixos Unstable yesterday and since then QtPass isn't working properly anymore. It will display all stored sites/entries just fine, but when selecting one, the GPG password entry won't appear - hence nothing being displayed.

pass on the cli still works fine.

### Steps to reproduce

Switch to Nixos-Unstable channel
Install QtPass
Add a few sites (through the cli)
Try to see them in QtPass

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.09pre112899.129f8d7e99 (Hummingbird)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.13

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.09pre112899.129f8d7e99"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28335

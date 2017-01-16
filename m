From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proper way of creating a hook for network devices?
Date: Mon, 16 Jan 2017 08:04:16 +0000
Message-ID: <21920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21920
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

What is the proper way in  NixOS to create a hook for network devices or more specifically for my builtin WWAN modem?

Background:
I do not want SpiderOak to sync when I am using my mobile broadband. Since SpiderOak does not have a way of pausing or halting the sync via CLI, at least what I am aware of, I simply want to kill SpiderOak when the modem gets connected and start SpiderOak when the modem gets disconnected. This way I ensure syncing with WiFi only.

### Steps to reproduce
N/A

## Technical details

Hardware: Lenovo X1 Carbon

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
16.09.1445.e9a8853 (Flounder)

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.4

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"16.09.1445.e9a8853"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21920

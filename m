From: "andrewufrank" <andrewufrank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blank screen after login
Date: Mon, 01 May 2017 06:13:42 +0000
Message-ID: <25377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25377
X-GitHub-Login: andrewufrank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
press login - screen goes blank for a while before the logo appears - then goes blank again. the first blank is very unsettling for a new user (first time start nixos: is it working? is it dead?).
i am on very slow hardware (eeePC with slow sd car - i was just testing).

it would be ok when the login screen just shows a differen cursor (hourglass, circle) to indicate that something is happening.

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`) 1.11.8 - default config after installation
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25377

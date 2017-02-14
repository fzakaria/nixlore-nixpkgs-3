From: "r-raymond" <r-raymond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser does not find tor executable
Date: Tue, 14 Feb 2017 09:49:06 +0000
Message-ID: <22781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22781
X-GitHub-Login: r-raymond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to start tor-browser, a dialog pops up

    Unable to start Tor.
    The Tor executable is missing.


### Steps to reproduce

add `tor-browser` to to installed packages and start it.

## Technical details

* System: 16.09.1623.74f24c7 (Flounder)  (Also reproducible on unstable)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 16.09.1623.74f24c7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22781

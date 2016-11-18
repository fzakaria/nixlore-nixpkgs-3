From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs25Macport does not register as an OS X app on OS X
Date: Fri, 18 Nov 2016 04:46:57 +0000
Message-ID: <20514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20514
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Macport version of Emacs 25 builds fine, but doesn't show up in spotlight. Running the emacs command from the terminal only gets me a terminal version of Emacs, not a window.

I had an older Emacs 24 Macport package that worked correctly. I also just replaced it with the normal Emacs 25 package which *did* get installed properly as a Mac app, callable from Spotlight.

### Steps to reproduce

Install `emacs25Macport` on OS X and try launching emacs from Spotlight.

## Technical details

* System: OS X 10.11.6
* Nix version: nix-env (Nix) 1.11.2
* Nixpkgs version: 17.03pre95548.8ef3eae

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20514

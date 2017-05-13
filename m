From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs hexl-mode
Date: Sat, 13 May 2017 08:19:19 +0000
Message-ID: <25756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25756
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

emacs 25.1 hexl mode does not work, wrapper failure.

### Steps to reproduce

M-x hexl-mode
Searching for program: No such file or directory, /nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec/emacs/25.1/x86_64-unknown-linux-gnu/hexl

$ find /nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec
/nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec
/nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec/.emacs-wrapped
/nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec/.emacs-wrapped/25.1
/nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec/.emacs-wrapped/25.1/x86_64-unknown-linux-gnu
/nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec/.emacs-wrapped/25.1/x86_64-unknown-linux-gnu/update-game-score
/nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec/.emacs-wrapped/25.1/x86_64-unknown-linux-gnu/profile
/nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec/.emacs-wrapped/25.1/x86_64-unknown-linux-gnu/movemail
/nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec/.emacs-wrapped/25.1/x86_64-unknown-linux-gnu/hexl
/nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec/.emacs-wrapped/25.1/x86_64-unknown-linux-gnu/rcs2log
/nix/store/jkh5n5f7fw64rfkbb28nr82klpvjl9zp-emacs-25.1/libexec/emacs

## Technical details
17.03.1123.4a7a03913d (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25756

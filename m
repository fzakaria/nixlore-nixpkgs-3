From: "00vareladavid" <00vareladavid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc is not visible
Date: Sun, 13 Aug 2017 12:44:17 +0000
Message-ID: <28234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28234
X-GitHub-Login: 00vareladavid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installing glibc has no effect no the ~/.nix-profile directory. I'm new to Nix, so I apologize in advance if I am misunderstanding the expected behavior: I would expect ~/.nix-profile/inlcude and ~/.nix-profile/lib to be updated with the proper files, but they don't appear to change at all. (As context, I am trying to get clang and lld to compile a c program using only packages on nixpkgs)

### Steps to reproduce
I ran `nix-env -i glibc` to install the package. It seems to have installed glibc version 2.25 from the nixpkgs repo.

## Technical details
I'm running Nix version 1.11.13 on a fresh install of debian stretch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28234

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox.unwrapped.updateScript seems to fail
Date: Thu, 08 Nov 2018 17:21:56 +0000
Message-ID: <49920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49920
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Updater script tries to build `firefox-unwrapped` as an attribute name and fails, to the best of my knowledge.

### Steps to reproduce

Build and run `firefox.unwrapped.updateScript`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(raskin): `""`
 - nixpkgs: `/home/repos/nixpkgs`

Indeed I do not use channels now.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49920

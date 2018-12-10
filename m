From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing package fails to build (regression from 79b94624)
Date: Mon, 10 Dec 2018 11:43:48 +0000
Message-ID: <51825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51825
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The "syncthing" package fails to build after 79b94624 (identified by bisect).

### Steps to reproduce

nix-build -A syncthing

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.80-1-lts, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(delroth): `"nixpkgs-19.03pre160749.3a393eecafb"`
 - nixpkgs: `/home/delroth/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51825

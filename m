From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs-8.15.0: missing binary download for darwin
Date: Wed, 23 Jan 2019 22:12:29 +0000
Message-ID: <54517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54517
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `nodejs-8.15.0` package doesn't seem to have a binary download for darwin. Both of my machines are currently building nodejs from scratch right now and this is very surprising.

### Steps to reproduce

Install `nodejs-8.15.0`

In my particular case, I had `nodejs-8.14.1` installed and I ran `nix-env -u`, but I would imagine a fresh install of `nodejs` would also do the trick.

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(kevin): `"nixpkgs-19.03pre167241.2a858b3f766"`
 - nixpkgs: `/Users/kevin/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54517

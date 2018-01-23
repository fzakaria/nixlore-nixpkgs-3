From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chrome-gnome-shell doesn't work in 17.09
Date: Tue, 23 Jan 2018 05:37:14 +0000
Message-ID: <34184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34184
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Gnome-Shell integration with `chrome-gnome-shell` doesn't work.

### Steps to reproduce

Open Firefox or Chromium, browse to http://extensions.gnome.org. Page says extension is installed but native host connector isn't running, even when `chrome-gnome-shell` is installed with `nix-env`.

### Things tried

See comments at the end of #26981

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 17.09.2826.5141f28405e (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(user): `""`
 - channels(root): `"nixos-17.09.2826.5141f28405e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34184

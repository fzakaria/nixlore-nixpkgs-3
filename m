From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: browserpass not working ("Error: Specified native messaging host not found.")
Date: Thu, 15 Nov 2018 19:24:52 +0000
Message-ID: <50425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50425
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I reported this for browserpass, but they think it's a bug in the package: https://github.com/browserpass/browserpass/issues/299


### Steps to reproduce

- Install browserpass through nixpkgs: https://github.com/browserpass/browserpass#installing-the-host-application
- Install the chrome plugin: https://github.com/browserpass/browserpass#installing-the-chrome-extension
- Press the icon to see the error message

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 18.09.1228.a4c4cbb613c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(simendsjo): `""`
 - channels(root): `"nixos-18.09.1228.a4c4cbb613c, nixos1803-18.03.133311.5d19e3e78fb, nixos1809-18.09.932.09195057114"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50425

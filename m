From: "Ameliorate" <Ameliorate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: multimc does not create a system menu entry/.desktop file
Date: Fri, 29 Jun 2018 18:56:27 +0000
Message-ID: <42784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42784
X-GitHub-Login: Ameliorate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The multimc package does not install a .desktop file, causing it to not show up in the system application launcher.

### Steps to reproduce

* Install multimc (nix-env -i multimc)
* Logout or reboot
* Search through the system launcher menu. No MultiMC entry will be present.
* Verify that multimc is installed by running `MultiMC` in the terminal.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132797.0a70d65fd47 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132304.45cd6090d9a"`
 - channels(amelorate): `"nixos-18.03.132304.45cd6090d9a, nixos-unstable-18.09pre139651.6db7f92cc2a"`
 - nixpkgs: `/nix/store/nlyhbhcfbsjmzysgzrpqm4hqlf0krpqh-nixexprs.tar.xz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42784

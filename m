From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-zsh-completions only works when installed in the profile
Date: Sat, 27 Jan 2018 15:38:53 +0000
Message-ID: <34333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34333
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have ``environment.systemPackages = [ nix-zsh-completions ];`` in my config.
When I type ``nix-env -TAB`` I get no completion, or completion of a filename containing ``-``.
When I run ``nix-env -f $NIXPKGS -iA nix-zsh-completions``, open a new shell and try again, it works as expected.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.14, NixOS, 18.03.git.cb8ff8f (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(bart): `""`
 - channels(root): `"nixos-18.03pre126246.a4f433c03cc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34333

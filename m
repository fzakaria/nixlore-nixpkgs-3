From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p agda` fails
Date: Mon, 18 Feb 2019 12:47:21 +0000
Message-ID: <55964.c464719601@nixpkgs.nixlore.dev>
In-Reply-To: <55964@nixpkgs.nixlore.dev>
References: <55964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55964#issuecomment-464719601
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also fails on NixOS:

```
[davidak@ethmoid:~]$ nix-shell -p agda
error: cannot coerce a set to a string, at /nix/store/yqhfqlplypysidkvqq3vfi5jf2qxd33l-nixos-18.09.2203.9bd45dddf81/nixos/pkgs/stdenv/generic/make-derivation.nix:177:11
```

---

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.101, NixOS, 18.09.2203.9bd45dddf81 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2203.9bd45dddf81, nixos-hardware, nixos-unstable-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

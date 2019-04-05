From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wire-desktop: Only blank window shown
Date: Fri, 05 Apr 2019 20:39:22 +0000
Message-ID: <56224.c480414758@nixpkgs.nixlore.dev>
In-Reply-To: <56224@nixpkgs.nixlore.dev>
References: <56224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56224#issuecomment-480414758
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I can not reproduce this. Wire seems to start fine for me on `release-18.09`

```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.109, NixOS, 18.09.2456.43ba99fa035 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2456.43ba99fa035"`
 - channels(arian): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

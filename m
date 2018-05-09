From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE: "lock screen before sleep" not working
Date: Wed, 09 May 2018 21:02:45 +0000
Message-ID: <38492.c387874819@nixpkgs.nixlore.dev>
In-Reply-To: <38492@nixpkgs.nixlore.dev>
References: <38492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38492#issuecomment-387874819
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue in GNOME. "Screen Lock" is "On", but it don't lock when suspending.

![screenshot from 2018-05-09 21-38-16](https://user-images.githubusercontent.com/91113/39839586-d32ab64a-53dc-11e8-886d-2a3741712207.png)

Reproduced with:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.03.132275.2352d46904d (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132275.2352d46904d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

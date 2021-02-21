From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM does not work
Date: Sun, 21 Feb 2021 09:28:08 +0000
Message-ID: <78286.c782826627@nixpkgs.nixlore.dev>
In-Reply-To: <78286@nixpkgs.nixlore.dev>
References: <78286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78286#issuecomment-782826627
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is still present on my system.
```console
$ nix-shell -p nix-info --run "nix-info -m"                         ~/
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99-hardened1, NixOS, 20.09.3223.38eaa62f283 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(alexey): `"unstable-21.05pre271399.e88bfd7c928"`
 - channels(root): `"nixos-20.09.3223.38eaa62f283"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

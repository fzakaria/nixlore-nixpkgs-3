From: "AdsonCicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No cursor themes in Xfce
Date: Sat, 24 Sep 2022 05:47:19 +0000
Message-ID: <21442.c1256872653@nixpkgs.nixlore.dev>
In-Reply-To: <21442@nixpkgs.nixlore.dev>
References: <21442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21442#issuecomment-1256872653
X-GitHub-Login: AdsonCicilioti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has been fixed in 8a039ff219a9d7630679803c1cbf82c82741b801.
> 
> I can't reproduce the issue (tried `nix-env -iA nixos.vanilla-dmz`):
> 
>     * system: `"x86_64-linux"`
> 
>     * host os: `Linux 4.14.5, NixOS, 18.03.git.ab1d2a5 (Impala)`
> 
>     * multi-user?: `yes`
> 
>     * sandbox: `yes`
> 
>     * version: `nix-env (Nix) 1.11.16`
> 
>     * channels(root): `"overlay, nixos-18.03pre122666.afe9649210c"`
> 
>     * channels(chronos): `""`
> 
>     * nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Same problem in Gnome.

My Icon Themes placed in `~/.icons` are listed and defined, but not applied.

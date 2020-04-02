From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add freedesktop/gnome/myself maintainers
Date: Thu, 02 Apr 2020 00:42:17 +0000
Message-ID: <84059.rc401990061@nixpkgs.nixlore.dev>
In-Reply-To: <84059.patch.b0ac19e05067@nixpkgs.nixlore.dev>
References: <84059@nixpkgs.nixlore.dev> <84059.patch.b0ac19e05067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84059#discussion_r401990061
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nm-applet.nix b/nixos/modules/programs/nm-applet.nix
> @@ -1,6 +1,10 @@
>  { config, lib, pkgs, ... }:
>  
>  {
> +  meta = {
> +    maintainers = teams.freedesktop.members;

```suggestion
    maintainers = lib.teams.freedesktop.members;
```

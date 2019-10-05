From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mutter eglstreams
Date: Sat, 05 Oct 2019 10:54:15 +0000
Message-ID: <70295.rc331742859@nixpkgs.nixlore.dev>
In-Reply-To: <70295.patch.d41a2e33989e@nixpkgs.nixlore.dev>
References: <70295@nixpkgs.nixlore.dev> <70295.patch.d41a2e33989e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70295#discussion_r331742859
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -88,11 +88,21 @@ in
>        wayland = mkOption {
>          default = true;
>          description = ''
> -          Allow GDM run on Wayland instead of Xserver
> +          Allow GDM run on Wayland instead of Xserver.

```suggestion
          Allow GDM to run on Wayland instead of Xserver.
```

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formatter: init at 0.3.0
Date: Sun, 06 Oct 2019 14:28:51 +0000
Message-ID: <70512.rc331792390@nixpkgs.nixlore.dev>
In-Reply-To: <70512.patch.d51e0597dacd@nixpkgs.nixlore.dev>
References: <70512@nixpkgs.nixlore.dev> <70512.patch.d51e0597dacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70512#discussion_r331792390
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/formatter/default.nix b/pkgs/applications/misc/formatter/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, pantheon
> +, python3
> +, glib
> +, gtk3
> +, hicolor-icon-theme
> +, hfsprogs
> +, libgee
> +, wrapGAppsHook }:

```suggestion
, wrapGAppsHook 
}:
```

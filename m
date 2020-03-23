From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.warpinator: init at 1.0.8
Date: Mon, 23 Mar 2020 19:43:49 +0000
Message-ID: <83125.rc396712458@nixpkgs.nixlore.dev>
In-Reply-To: <83125@nixpkgs.nixlore.dev>
References: <83125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83125#discussion_r396712458
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/warp/default.nix b/pkgs/desktops/cinnamon/warp/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, python3
> +, gtk3
> +, wrapGAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "warp";
> +  version = "unstable-20200321";

```suggestion
  version = "unstable-2020-03-21";
```

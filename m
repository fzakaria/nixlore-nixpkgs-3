From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-desktop: init at 4.4.0
Date: Mon, 20 Jan 2020 00:24:32 +0000
Message-ID: <78060.rc368336482@nixpkgs.nixlore.dev>
In-Reply-To: <78060.patch.e105a952c23e@nixpkgs.nixlore.dev>
References: <78060@nixpkgs.nixlore.dev> <78060.patch.e105a952c23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78060#discussion_r368336482
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, xorg
> +, wrapGAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cinnamon-desktop";
> +  version = "4.4.0";
> +  enableParallelBuilding = true;

```suggestion
```

done by default with ninja

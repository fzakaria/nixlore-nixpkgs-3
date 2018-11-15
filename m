From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengrok: 0.12.1.5 -> 1.0
Date: Thu, 15 Nov 2018 02:03:43 +0000
Message-ID: <50334.rc233690086@nixpkgs.nixlore.dev>
In-Reply-To: <50334.patch.45923f698dec@nixpkgs.nixlore.dev>
References: <50334@nixpkgs.nixlore.dev> <50334.patch.45923f698dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50334#discussion_r233690086
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/opengrok/default.nix b/pkgs/development/tools/misc/opengrok/default.nix
> @@ -1,10 +1,10 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    name = "opengrok-${version}";
>    version = "1.0";
>  
> -  # 1.0 is the latest distributed as a .tar.gz file.
> +  # 0.12.1.5 is the latest distributed as a .tar.gz file.
>    # Newer are distribued as .zip so a source build is required.

Now that you've changed the `src` attribute to a more standard looking fetch, you can probably delete this whole comment and the one following it.

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: Added version to name; removed = with pkgs;
Date: Sat, 18 Feb 2017 18:37:11 +0000
Message-ID: <22949.rc101899360@nixpkgs.nixlore.dev>
In-Reply-To: <22949.patch.f6e30775c479@nixpkgs.nixlore.dev>
References: <22949@nixpkgs.nixlore.dev> <22949.patch.f6e30775c479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22949#discussion_r101899360
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/worker/default.nix b/pkgs/applications/misc/worker/default.nix
> @@ -1,15 +1,15 @@
> [...]
>      sha256 = "1xy02jdf60wg2jycinl6682xg4zvphdj80f8xgs26ip45iqgkmvw";
>    };
>  
> -  buildInputs = with pkgs; [ xorg.libX11 ];
> +  buildInputs = [ xorg.libX11 ];
>  
>    meta = with stdenv.lib; {
>      description = "a two-pane file manager with advanced file manipulation features";

Please capitalize `meta.description` per the packaging guidelines.

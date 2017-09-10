From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: minor derivation improvements
Date: Sun, 10 Sep 2017 18:25:05 +0000
Message-ID: <29184.rc137956472@nixpkgs.nixlore.dev>
In-Reply-To: <29184.rc137956444@nixpkgs.nixlore.dev>
References: <29184@nixpkgs.nixlore.dev> <29184.rc137956444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29184#discussion_r137956472
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/yabar/default.nix b/pkgs/applications/window-managers/yabar/default.nix
> @@ -1,38 +1,49 @@
> [...]
> +, xcbutilwm, alsaLib, wirelesstools, asciidoc, libxslt, makeWrapper
> +, configFile ? null, lib
> +}:
>  
>  stdenv.mkDerivation rec {
>    name    = "yabar-${version}";
> -  version = "0.4.0";
> +  version = "2017-09-09";

(at least if upstream plan to make future stable releases)

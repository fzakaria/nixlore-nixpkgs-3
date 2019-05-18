From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdiff3: 1.7.x -> 1.8.1
Date: Sat, 18 May 2019 06:17:19 +0000
Message-ID: <61623.rc285331024@nixpkgs.nixlore.dev>
In-Reply-To: <61623.rc285325988@nixpkgs.nixlore.dev>
References: <61623@nixpkgs.nixlore.dev> <61623.rc285325988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61623#discussion_r285331024
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/kdiff3/default.nix b/pkgs/tools/text/kdiff3/default.nix
> @@ -1,35 +1,18 @@
> [...]
> +  src = fetchurl {
> +    url = "https://download.kde.org/stable/${pname}/${pname}-${version}.tar.xz";
> +    sha256 = "083pz5c1w7l9h4sb8zz8a763yph5sk3mxnhpdykz1rrggy9f8p54";
>    };
>  
> -  setSourceRoot = ''sourceRoot="$(echo */kdiff3/)"'';
> -
> -  patches = [

**Perfect**! Thanks for the great investigation and sharing what you found.  A+ would be reviewed again. ;)

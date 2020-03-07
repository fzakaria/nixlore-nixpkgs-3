From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goattracker: init at 2.75
Date: Sat, 07 Mar 2020 22:14:56 +0000
Message-ID: <81025.rc389316097@nixpkgs.nixlore.dev>
In-Reply-To: <81025.rc388278598@nixpkgs.nixlore.dev>
References: <81025@nixpkgs.nixlore.dev> <81025.rc388278598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81025#discussion_r389316097
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/goattracker/default.nix b/pkgs/applications/audio/goattracker/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +};
> +
> +in stdenv.mkDerivation rec {
> +  pname = "goattracker";
> +  version = "2.75";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/goattracker2/GoatTracker%202/${version}/GoatTracker_${version}.zip";

Seems to work, thanks!

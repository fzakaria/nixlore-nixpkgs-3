From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 03:17:51 +0000
Message-ID: <38149.rc178447151@nixpkgs.nixlore.dev>
In-Reply-To: <38149.patch.42d3b5c846da@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.patch.42d3b5c846da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178447151
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
> @@ -16,12 +16,12 @@ stdenv.mkDerivation rec {
> [...]
> -    sha256 = "1v3lghx75l05hssgwxdxsgrxpn10gxlgkfb6vq0rl0hnpdqmj9b7";
> +    sha256 = "0mlp9ms5hfbyzyvmc9xgi7934g4zrh1sbgky2p9zc5fqprvs0rbb";
>    };
>  
>    outputs = [ "out" "dev" ];
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ meson ninja pkgconfig ];

`gobjectIntrospection` is missing.

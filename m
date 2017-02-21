From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.1.0 -> 2.2.0
Date: Tue, 21 Feb 2017 08:28:56 +0000
Message-ID: <22710.rc102152678@nixpkgs.nixlore.dev>
In-Reply-To: <22710.patch.fdd654a7a9fa@nixpkgs.nixlore.dev>
References: <22710@nixpkgs.nixlore.dev> <22710.patch.fdd654a7a9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22710#discussion_r102152678
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
> @@ -1,29 +1,26 @@
> [...]
>      repo = "openshot-qt";
>      rev = "v${version}";
> -    sha256 = "1cyr5m1n6qcb9bzkhh3v6ka91a6x9c50dl5j0ilrc8vj0mb43g8c";
> +    sha256 = "0dg4fkkci1rz49yrdd4fa1whv10c1pgm3cl4i49452ckqa7qg037";
>    };
>  
> -  buildInputs = [doxygen python3Packages.python makeWrapper ffmpeg];
> +  buildInputs = [ doxygen python3Packages.python ffmpeg makeWrapper ];

cmake and doxygen (probably)  should go into nativeBuildInputs.

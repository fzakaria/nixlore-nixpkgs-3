From: "timothee-haudebourg" <timothee-haudebourg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Renoise version 3.2.0
Date: Wed, 16 Oct 2019 16:30:35 +0000
Message-ID: <70534.rc335581832@nixpkgs.nixlore.dev>
In-Reply-To: <70534.rc332779297@nixpkgs.nixlore.dev>
References: <70534@nixpkgs.nixlore.dev> <70534.rc332779297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70534#discussion_r335581832
X-GitHub-Login: timothee-haudebourg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -15,25 +14,17 @@ in
> [...]
>      if stdenv.hostPlatform.system == "x86_64-linux" then
>          if releasePath == null then
> -        fetchurl {
> -          url = "https://files.renoise.com/demo/Renoise_${urlVersion version}_Demo_x86_64.tar.bz2";
> -          sha256 = "0pan68fr22xbj7a930y29527vpry3f07q3i9ya4fp6g7aawffsga";
> -        }
> +		    fetchurl {
> +		      url = "https://files.renoise.com/demo/Renoise_${urlVersion version}_Demo_Linux.tar.gz";

Good idea. Done.

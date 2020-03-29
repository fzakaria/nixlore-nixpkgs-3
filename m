From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaLulzbot: Fix build breakage around OpenMP compatibility
Date: Sun, 29 Mar 2020 15:18:56 +0000
Message-ID: <83604.rc399811861@nixpkgs.nixlore.dev>
In-Reply-To: <83604.rc399808354@nixpkgs.nixlore.dev>
References: <83604@nixpkgs.nixlore.dev> <83604.rc399808354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83604#discussion_r399811861
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/lulzbot/curaengine.nix b/pkgs/applications/misc/cura/lulzbot/curaengine.nix
> @@ -10,6 +10,8 @@ gcc8Stdenv.mkDerivation rec {
>      sha256 = "0wdkvg1hmqp1gaym804lw09x4ngf5ffasd861jhflpy7djbmkfn8";
>    };
>  
> +  patches = [ ./curaengine-openmp-compat.patch ];

...will be amending with comments conveying the same information as the above.

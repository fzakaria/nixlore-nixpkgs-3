From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json-c: 0.12 -> 0.12.1
Date: Mon, 01 May 2017 14:25:53 +0000
Message-ID: <25392.rc114130946@nixpkgs.nixlore.dev>
In-Reply-To: <25392.patch.ab55c0c2c229@nixpkgs.nixlore.dev>
References: <25392@nixpkgs.nixlore.dev> <25392.patch.ab55c0c2c229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25392#discussion_r114130946
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/json-c/default.nix b/pkgs/development/libraries/json-c/default.nix
> @@ -1,14 +1,12 @@
> [...]
> +  name = "json-c-0.12.1";
>    src = fetchurl {
>      url    = "https://s3.amazonaws.com/json-c_releases/releases/${name}-nodoc.tar.gz";
> -    sha256 = "0dgvjjyb9xva63l6sy70sdch2w4ryvacdmfd3fg2f2v13lqx5mkg";
> +    sha256 = "148jkvpnxmg1fwwigp0nq9qbd5vzpnmgiw3y34w7k6fymalpsqas";
>    };
>  
> -  patches = [ ./unused-variable.patch ];

please also remove the patch file

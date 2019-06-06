From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: enable check and parallel building
Date: Thu, 06 Jun 2019 20:07:50 +0000
Message-ID: <62025.rc291350408@nixpkgs.nixlore.dev>
In-Reply-To: <62025.rc287558943@nixpkgs.nixlore.dev>
References: <62025@nixpkgs.nixlore.dev> <62025.rc287558943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62025#discussion_r291350408
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -80,6 +83,7 @@ stdenv.mkDerivation (rec {
>      description = "Lossless data-compression library";
>      license = licenses.zlib;
>      platforms = platforms.all;
> +    maintainers = [ ];

Removed the irrelevant change

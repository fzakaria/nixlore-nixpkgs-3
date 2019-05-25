From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: enable check and parallel building
Date: Sat, 25 May 2019 10:45:35 +0000
Message-ID: <62025.rc287558943@nixpkgs.nixlore.dev>
In-Reply-To: <62025.patch.de5fc096f76b@nixpkgs.nixlore.dev>
References: <62025@nixpkgs.nixlore.dev> <62025.patch.de5fc096f76b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62025#discussion_r287558943
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -80,6 +83,7 @@ stdenv.mkDerivation (rec {
>      description = "Lossless data-compression library";
>      license = licenses.zlib;
>      platforms = platforms.all;
> +    maintainers = [ ];

irrelevant change

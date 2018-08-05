From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 05:12:50 +0000
Message-ID: <44446.rc207725592@nixpkgs.nixlore.dev>
In-Reply-To: <44446.rc207704438@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.rc207704438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207725592
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/btfs/default.nix b/pkgs/os-specific/linux/btfs/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>  
>    preInstall = ''
>      substituteInPlace scripts/btplay \
> -      --replace "/usr/bin/env python" "${python}/bin/python"
> +      --replace "/usr/bin/env python" "${python3}/bin/python"

ah, yes

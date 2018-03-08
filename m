From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: fixes
Date: Thu, 08 Mar 2018 23:32:07 +0000
Message-ID: <36581.rc173325723@nixpkgs.nixlore.dev>
In-Reply-To: <36581.patch.54e2c28b09d9@nixpkgs.nixlore.dev>
References: <36581@nixpkgs.nixlore.dev> <36581.patch.54e2c28b09d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36581#discussion_r173325723
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/apvlv/default.nix b/pkgs/applications/misc/apvlv/default.nix
> @@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
>      '';
>  
>      license = licenses.lgpl2;
> -    platforms = platforms.unix;
> +    platforms = platforms.linux;

hexdump wasn't enough to get this working?

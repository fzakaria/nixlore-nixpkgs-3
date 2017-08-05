From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nwjs 0.23
Date: Sat, 05 Aug 2017 14:39:40 +0000
Message-ID: <27882.rc131523143@nixpkgs.nixlore.dev>
In-Reply-To: <27882.rc131523062@nixpkgs.nixlore.dev>
References: <27882@nixpkgs.nixlore.dev> <27882.rc131523062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27882#discussion_r131523143
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nixui/default.nix b/pkgs/tools/package-management/nixui/default.nix
> @@ -42,3 +42,4 @@ stdenv.mkDerivation rec {
>      platforms = stdenv.lib.platforms.unix;
>    };
>  }
> +/

Thanks, dunno how that sneaked in. Fixed.

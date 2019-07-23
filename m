From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barrier: 2.1.1 -> 2.2.0
Date: Tue, 23 Jul 2019 09:04:33 +0000
Message-ID: <65293.rc306207787@nixpkgs.nixlore.dev>
In-Reply-To: <65293.rc306203062@nixpkgs.nixlore.dev>
References: <65293@nixpkgs.nixlore.dev> <65293.rc306203062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65293#discussion_r306207787
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
> @@ -1,26 +1,20 @@
> [...]
>    avahiWithLibdnssdCompat ? avahi.override { withLibdnssdCompat = true; }
>  }:
>  
> -stdenv.mkDerivation rec {
> +mkDerivation rec {
>    name = "barrier-${version}";
> -  version = "2.1.1";
> +  version = "2.2.0";

well i launched it and everything seems to be working, so I'll make it 2.3.0 for now but may revert later if bugs arise

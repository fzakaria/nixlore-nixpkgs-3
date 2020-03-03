From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EVDI: 2019-01-16 -> 2019-02-25
Date: Tue, 03 Mar 2020 13:15:31 +0000
Message-ID: <81012.rc387010295@nixpkgs.nixlore.dev>
In-Reply-To: <81012.patch.473c80526ae8@nixpkgs.nixlore.dev>
References: <81012@nixpkgs.nixlore.dev> <81012.patch.473c80526ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81012#discussion_r387010295
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -2,25 +2,25 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "evdi";
> -  version = "-unstable-20190116";
> +  version = "-unstable-20200222";

This should just be `unstable-20200222` and not `-unstable-20200222`.

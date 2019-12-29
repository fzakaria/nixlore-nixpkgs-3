From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 15:43:39 +0000
Message-ID: <75798.rc361857631@nixpkgs.nixlore.dev>
In-Reply-To: <75798.rc361815793@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.rc361815793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361857631
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -14,56 +15,50 @@ stdenv.mkDerivation rec {
>      owner = "facebook";
>    };
>  
> +  outputs = [ "out" "lib" "dev" ];

I'm not saying it should not be done. It can be left for later, for sure.

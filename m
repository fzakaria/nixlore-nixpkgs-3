From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Fri, 12 Oct 2018 21:54:49 +0000
Message-ID: <47965.rc224925058@nixpkgs.nixlore.dev>
In-Reply-To: <47965.rc224920519@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev> <47965.rc224920519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#discussion_r224925058
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -21,8 +21,6 @@ stdenv.mkDerivation rec {
>    ];
>  
>    checkInputs = [ file ];
> -  doCheck = false; # fails with "zstd: --list does not support reading from standard input"

Done!

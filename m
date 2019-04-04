From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Thu, 04 Apr 2019 04:12:24 +0000
Message-ID: <58834.rc272011641@nixpkgs.nixlore.dev>
In-Reply-To: <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r272011641
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -1,86 +1,41 @@
> [...]
> -    mkdir -pv $static/lib/
> -    mv -vi $out/lib/${LIBNAME}.a $static/lib/
> -
> -    install -d ''${!outputBin}/bin
> -    install -D ${stdenv.lib.concatStringsSep " " tools} ''${!outputBin}/bin
> -  '';
> -
>    enableParallelBuilding = true;

cmake automatically enables parallel building
```suggestion
```

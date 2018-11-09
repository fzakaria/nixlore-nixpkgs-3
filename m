From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yacreader: init at 9.5.0, libunarr: init at 1.0.1
Date: Fri, 09 Nov 2018 17:04:23 +0000
Message-ID: <49737.c437425693@nixpkgs.nixlore.dev>
In-Reply-To: <49737@nixpkgs.nixlore.dev>
References: <49737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49737#issuecomment-437425693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49737&attempt_id=db6772dc-30dd-464b-8e38-4a273a745e81)

Attempted: libunarr, yacreader

Partial log (click to expand)
```
shrinking /nix/store/hixd98qb2fqbsyqfvi73a0njsq7gi66b-yacreader-9.5.0/bin/YACReader
gzipping man pages under /nix/store/hixd98qb2fqbsyqfvi73a0njsq7gi66b-yacreader-9.5.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hixd98qb2fqbsyqfvi73a0njsq7gi66b-yacreader-9.5.0/bin
patching script interpreter paths in /nix/store/hixd98qb2fqbsyqfvi73a0njsq7gi66b-yacreader-9.5.0
checking for references to /build in /nix/store/hixd98qb2fqbsyqfvi73a0njsq7gi66b-yacreader-9.5.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/q2yqzh61rb0s6v961sjcwy0is3j50nmi-libunarr-1.0.1
/nix/store/hixd98qb2fqbsyqfvi73a0njsq7gi66b-yacreader-9.5.0
```

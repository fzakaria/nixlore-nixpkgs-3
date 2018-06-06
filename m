From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptoverif: 1.28 -> 2.00
Date: Wed, 06 Jun 2018 12:15:10 +0000
Message-ID: <41570.c395047480@nixpkgs.nixlore.dev>
In-Reply-To: <41570@nixpkgs.nixlore.dev>
References: <41570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41570#issuecomment-395047480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41570&attempt_id=a064595c-0fb2-463a-8362-c54b6c608922)

Attempted: cryptoverif

Partial log (click to expand)
```
60 states, 582 transitions, table size 2688 bytes
File "main.ml", line 215, characters 17-33:
Warning 3: deprecated: String.uppercase
Use String.uppercase_ascii instead.
installing
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8migaj20gx7qv3j2lvk41bm5y9hsxysy-cryptoverif-2.00/libexec  /nix/store/8migaj20gx7qv3j2lvk41bm5y9hsxysy-cryptoverif-2.00/bin
patching script interpreter paths in /nix/store/8migaj20gx7qv3j2lvk41bm5y9hsxysy-cryptoverif-2.00
/nix/store/8migaj20gx7qv3j2lvk41bm5y9hsxysy-cryptoverif-2.00
```

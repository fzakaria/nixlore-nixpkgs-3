From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: 4.0.5 -> 4.1.1
Date: Sat, 17 Feb 2018 17:09:33 +0000
Message-ID: <35078.c366455548@nixpkgs.nixlore.dev>
In-Reply-To: <35078@nixpkgs.nixlore.dev>
References: <35078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35078#issuecomment-366455548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35078&attempt_id=bbbfe886-e71c-4246-b258-585c915e7ae7)

Partial log (click to expand)
```
shrinking /nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1/lib/pdns/librandombackend.so
shrinking /nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1/lib/pdns/libopendbxbackend.so
shrinking /nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1/lib/pdns/libgsqlite3backend.so
gzipping man pages under /nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1/lib  /nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1/bin  /nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1/sbin 
patching script interpreter paths in /nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1
checking for references to /tmp/nix-build-powerdns-4.1.1.drv-0 in /nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1...
moving /nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1/sbin/* to /nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1/bin
/nix/store/baxx9glfi0b3iy76bch1dq40g6n4hfd9-powerdns-4.1.1
```

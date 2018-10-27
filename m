From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.6.35 -> 0.7.0
Date: Sat, 27 Oct 2018 13:23:24 +0000
Message-ID: <49259.c433619879@nixpkgs.nixlore.dev>
In-Reply-To: <49259@nixpkgs.nixlore.dev>
References: <49259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49259#issuecomment-433619879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49259&attempt_id=b3f3f8d1-c7e3-42fe-ab69-63c38e15833a)

Attempted: libsolv

Partial log (click to expand)
```
shrinking /nix/store/p2r5s3qjsw5sgkqhbldzc36f4yrr7nr0-libsolv-0.7.0/bin/mergesolv
shrinking /nix/store/p2r5s3qjsw5sgkqhbldzc36f4yrr7nr0-libsolv-0.7.0/lib64/libsolvext.so.1
shrinking /nix/store/p2r5s3qjsw5sgkqhbldzc36f4yrr7nr0-libsolv-0.7.0/lib64/libsolv.so.1
gzipping man pages under /nix/store/p2r5s3qjsw5sgkqhbldzc36f4yrr7nr0-libsolv-0.7.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p2r5s3qjsw5sgkqhbldzc36f4yrr7nr0-libsolv-0.7.0/lib64  /nix/store/p2r5s3qjsw5sgkqhbldzc36f4yrr7nr0-libsolv-0.7.0/bin
patching script interpreter paths in /nix/store/p2r5s3qjsw5sgkqhbldzc36f4yrr7nr0-libsolv-0.7.0
checking for references to /build in /nix/store/p2r5s3qjsw5sgkqhbldzc36f4yrr7nr0-libsolv-0.7.0...
moving /nix/store/p2r5s3qjsw5sgkqhbldzc36f4yrr7nr0-libsolv-0.7.0/lib64/* to /nix/store/p2r5s3qjsw5sgkqhbldzc36f4yrr7nr0-libsolv-0.7.0/lib
/nix/store/p2r5s3qjsw5sgkqhbldzc36f4yrr7nr0-libsolv-0.7.0
```

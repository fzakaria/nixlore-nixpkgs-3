From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.8.1 -> 4.8.3
Date: Wed, 28 Nov 2018 04:30:28 +0000
Message-ID: <51162.c442315944@nixpkgs.nixlore.dev>
In-Reply-To: <51162@nixpkgs.nixlore.dev>
References: <51162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51162#issuecomment-442315944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51162&attempt_id=55f9bddb-da1c-4e34-ad2c-8fb4ea5ee43e)

Attempted: z3

Partial log (click to expand)
```
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/96d0m6jmjq47hcgs9wy20hxvvfji2rcr-z3-4.8.3-lib/lib
patching script interpreter paths in /nix/store/96d0m6jmjq47hcgs9wy20hxvvfji2rcr-z3-4.8.3-lib
/nix/store/96d0m6jmjq47hcgs9wy20hxvvfji2rcr-z3-4.8.3-lib/lib/libz3.dylib: fixing dylib
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/37kzybhqwbjnqklxgv1agn5z02cl5xi1-z3-4.8.3-dev
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fl1lnxwk28fkspv60yk2aizp5qbjm2mf-z3-4.8.3-python/lib
patching script interpreter paths in /nix/store/fl1lnxwk28fkspv60yk2aizp5qbjm2mf-z3-4.8.3-python
/nix/store/ja7dd8kx971vrfmvb06q8z8ndbsr4bds-z3-4.8.3
```

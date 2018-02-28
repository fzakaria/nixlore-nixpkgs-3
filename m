From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ts: 0.7.6 -> 1.0
Date: Wed, 28 Feb 2018 05:02:05 +0000
Message-ID: <36068.c369122417@nixpkgs.nixlore.dev>
In-Reply-To: <36068@nixpkgs.nixlore.dev>
References: <36068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36068#issuecomment-369122417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36068&attempt_id=10490295-ae4f-4d2e-b171-31b2a9549c57)

Partial log (click to expand)
```
install -c -m 644 ts.1 /nix/store/fx773gqzc7zwjjyyr13s1rqa6z96ipw7-ts-1.0/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fx773gqzc7zwjjyyr13s1rqa6z96ipw7-ts-1.0
shrinking /nix/store/fx773gqzc7zwjjyyr13s1rqa6z96ipw7-ts-1.0/bin/ts
gzipping man pages under /nix/store/fx773gqzc7zwjjyyr13s1rqa6z96ipw7-ts-1.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fx773gqzc7zwjjyyr13s1rqa6z96ipw7-ts-1.0/bin 
patching script interpreter paths in /nix/store/fx773gqzc7zwjjyyr13s1rqa6z96ipw7-ts-1.0
checking for references to /tmp/nix-build-ts-1.0.drv-0 in /nix/store/fx773gqzc7zwjjyyr13s1rqa6z96ipw7-ts-1.0...
/nix/store/fx773gqzc7zwjjyyr13s1rqa6z96ipw7-ts-1.0
```

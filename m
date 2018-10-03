From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: init at 0.10.0
Date: Wed, 03 Oct 2018 20:55:47 +0000
Message-ID: <47381.c426799425@nixpkgs.nixlore.dev>
In-Reply-To: <47381@nixpkgs.nixlore.dev>
References: <47381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47381#issuecomment-426799425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47381&attempt_id=03efff98-77ad-4940-b634-527cb70d699a)

Attempted: boohu, boohu-ansi

Partial log (click to expand)
```
shrinking /nix/store/3a5rf09x3qjkn4qmjhc7c3wjd44wsnix-boohu-ansi-0.10.0-bin/bin/boohu-ansi
cannot find section .dynamic
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3a5rf09x3qjkn4qmjhc7c3wjd44wsnix-boohu-ansi-0.10.0-bin/bin
patching script interpreter paths in /nix/store/3a5rf09x3qjkn4qmjhc7c3wjd44wsnix-boohu-ansi-0.10.0-bin
checking for references to /build in /nix/store/3a5rf09x3qjkn4qmjhc7c3wjd44wsnix-boohu-ansi-0.10.0-bin...
cannot find section .dynamic
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/3h184ffmf4h11zyx5ya223xgm72dhnh7-boohu-0.10.0-bin
/nix/store/3a5rf09x3qjkn4qmjhc7c3wjd44wsnix-boohu-ansi-0.10.0-bin
```

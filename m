From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webhook: init at 2.6.8
Date: Sat, 06 Oct 2018 03:43:51 +0000
Message-ID: <47911.c427542932@nixpkgs.nixlore.dev>
In-Reply-To: <47911@nixpkgs.nixlore.dev>
References: <47911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47911#issuecomment-427542932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47911&attempt_id=08839f60-5c92-46c0-b17c-07d489544384)

Attempted: webhook

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rx6rwk9mdv2j8ji3f5pp6ks5q9gc7x9x-webhook-2.6.8-bin
shrinking /nix/store/rx6rwk9mdv2j8ji3f5pp6ks5q9gc7x9x-webhook-2.6.8-bin/bin/webhook
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rx6rwk9mdv2j8ji3f5pp6ks5q9gc7x9x-webhook-2.6.8-bin/bin
patching script interpreter paths in /nix/store/rx6rwk9mdv2j8ji3f5pp6ks5q9gc7x9x-webhook-2.6.8-bin
checking for references to /build in /nix/store/rx6rwk9mdv2j8ji3f5pp6ks5q9gc7x9x-webhook-2.6.8-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/rx6rwk9mdv2j8ji3f5pp6ks5q9gc7x9x-webhook-2.6.8-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: split a coreutils-full version
Date: Tue, 28 Aug 2018 21:36:12 +0000
Message-ID: <45720.c416748933@nixpkgs.nixlore.dev>
In-Reply-To: <45720@nixpkgs.nixlore.dev>
References: <45720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45720#issuecomment-416748933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45720&attempt_id=61b86486-30d6-45f1-898a-a7f0f42c8089)

Attempted: coreutils

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2xdf4mgczzfjwj1fmcz0jjx7plvvcgsq-coreutils-8.29
shrinking /nix/store/2xdf4mgczzfjwj1fmcz0jjx7plvvcgsq-coreutils-8.29/libexec/coreutils/libstdbuf.so
shrinking /nix/store/2xdf4mgczzfjwj1fmcz0jjx7plvvcgsq-coreutils-8.29/bin/coreutils
strip is /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/2xdf4mgczzfjwj1fmcz0jjx7plvvcgsq-coreutils-8.29/libexec  /nix/store/2xdf4mgczzfjwj1fmcz0jjx7plvvcgsq-coreutils-8.29/bin
checking for references to /build in /nix/store/2xdf4mgczzfjwj1fmcz0jjx7plvvcgsq-coreutils-8.29...
shrinking RPATHs of ELF executables and libraries in /nix/store/lx1xkb2n31k753c507k4kxzayngfgnvp-coreutils-8.29-info
strip is /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/lx1xkb2n31k753c507k4kxzayngfgnvp-coreutils-8.29-info...
/nix/store/2xdf4mgczzfjwj1fmcz0jjx7plvvcgsq-coreutils-8.29
```

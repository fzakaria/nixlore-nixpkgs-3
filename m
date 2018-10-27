From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopus: 1.2.1 -> 1.3
Date: Sat, 27 Oct 2018 04:19:21 +0000
Message-ID: <49208.c433589297@nixpkgs.nixlore.dev>
In-Reply-To: <49208@nixpkgs.nixlore.dev>
References: <49208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49208#issuecomment-433589297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49208&attempt_id=d9a756f2-35ae-4f7d-ac8d-9dbdd27f3d3b)

Attempted: libopus

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vcr80rfjmn992zp2j4q053rx596fr53h-libopus-1.3/lib
patching script interpreter paths in /nix/store/vcr80rfjmn992zp2j4q053rx596fr53h-libopus-1.3
checking for references to /build in /nix/store/vcr80rfjmn992zp2j4q053rx596fr53h-libopus-1.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/7vbz2mnpvc107fiain7j7fq539xax6b5-libopus-1.3-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7vbz2mnpvc107fiain7j7fq539xax6b5-libopus-1.3-dev/lib
patching script interpreter paths in /nix/store/7vbz2mnpvc107fiain7j7fq539xax6b5-libopus-1.3-dev
checking for references to /build in /nix/store/7vbz2mnpvc107fiain7j7fq539xax6b5-libopus-1.3-dev...
/nix/store/vcr80rfjmn992zp2j4q053rx596fr53h-libopus-1.3
```

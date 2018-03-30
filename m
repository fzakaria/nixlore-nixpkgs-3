From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some downloads in release-18.03 branch
Date: Fri, 30 Mar 2018 15:53:07 +0000
Message-ID: <38113.c377555306@nixpkgs.nixlore.dev>
In-Reply-To: <38113@nixpkgs.nixlore.dev>
References: <38113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38113#issuecomment-377555306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38113&attempt_id=76ea8696-239d-43ab-a1d5-c76709e63e47)

Attempted: cups

Partial log (click to expand)
```
/nix/store/w7a7w33905cy843n1rgvpi52qnc0xwq2-cups-2.2.6-lib/lib/libcupsmime.1.dylib: fixing dylib
/nix/store/w7a7w33905cy843n1rgvpi52qnc0xwq2-cups-2.2.6-lib/lib/libcupsppdc.1.dylib: fixing dylib
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4vwd4fw8x6pcchcs2aypsf3ngm7slgn-cups-2.2.6-dev/bin
patching script interpreter paths in /nix/store/k4vwd4fw8x6pcchcs2aypsf3ngm7slgn-cups-2.2.6-dev
/nix/store/k4vwd4fw8x6pcchcs2aypsf3ngm7slgn-cups-2.2.6-dev/bin/cups-config: interpreter directive changed from "/bin/sh" to "/nix/store/4cq7zlsqbs3l2lf7bb3vr03xxf0v2czz-bash-4.4-p12/bin/sh"
gzipping man pages under /nix/store/adm3zfhvfq6wddiski2xvz7s8ykhprl5-cups-2.2.6-man/share/man/
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/adm3zfhvfq6wddiski2xvz7s8ykhprl5-cups-2.2.6-man
/nix/store/88if03w7wd65arww6xghvpag3kcasjvc-cups-2.2.6
```

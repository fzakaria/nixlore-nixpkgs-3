From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: 5.2.2 -> 5.2.3
Date: Mon, 07 May 2018 10:55:49 +0000
Message-ID: <40105.c387030040@nixpkgs.nixlore.dev>
In-Reply-To: <40105@nixpkgs.nixlore.dev>
References: <40105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40105#issuecomment-387030040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40105&attempt_id=e05011b7-d764-466b-9eb5-d1d412aa6399)

Attempted: gnuplot

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gnuplot-5.2.3.drv-0/gnuplot-5.2.3'
make[1]: Leaving directory '/private/tmp/nix-build-gnuplot-5.2.3.drv-0/gnuplot-5.2.3'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/1ydmpajhrin6d78162jzgyibv7k8mcwp-gnuplot-5.2.3/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ydmpajhrin6d78162jzgyibv7k8mcwp-gnuplot-5.2.3/libexec  /nix/store/1ydmpajhrin6d78162jzgyibv7k8mcwp-gnuplot-5.2.3/bin
patching script interpreter paths in /nix/store/1ydmpajhrin6d78162jzgyibv7k8mcwp-gnuplot-5.2.3
/nix/store/1ydmpajhrin6d78162jzgyibv7k8mcwp-gnuplot-5.2.3
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.6.1 -> 3.6.2
Date: Sat, 07 Apr 2018 18:28:27 +0000
Message-ID: <38565.c379489629@nixpkgs.nixlore.dev>
In-Reply-To: <38565@nixpkgs.nixlore.dev>
References: <38565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38565#issuecomment-379489629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38565&attempt_id=e734f10a-1c54-49c3-8e68-972e6ea080ff)

Attempted: geos

Partial log (click to expand)
```
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/private/tmp/nix-build-geos-3.6.2.drv-0/geos-3.6.2'
make[2]: Leaving directory '/private/tmp/nix-build-geos-3.6.2.drv-0/geos-3.6.2'
make[1]: Leaving directory '/private/tmp/nix-build-geos-3.6.2.drv-0/geos-3.6.2'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/psr7b42j4l8bkbgcxlc8i2kdsqhcvsi6-geos-3.6.2/lib  /nix/store/psr7b42j4l8bkbgcxlc8i2kdsqhcvsi6-geos-3.6.2/bin
patching script interpreter paths in /nix/store/psr7b42j4l8bkbgcxlc8i2kdsqhcvsi6-geos-3.6.2
/nix/store/psr7b42j4l8bkbgcxlc8i2kdsqhcvsi6-geos-3.6.2/bin/geos-config: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
```

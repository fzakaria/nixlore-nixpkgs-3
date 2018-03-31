From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbitcointrader: 1.10.01 -> 1.40.13
Date: Sat, 31 Mar 2018 01:54:34 +0000
Message-ID: <38160.c377657659@nixpkgs.nixlore.dev>
In-Reply-To: <38160@nixpkgs.nixlore.dev>
References: <38160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38160#issuecomment-377657659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38160&attempt_id=900ef0f1-ac92-4410-823e-327f2455fe5f)

Attempted: qtbitcointrader

Partial log (click to expand)
```
ld: warning: directory not found for option '-F/lib'
installing
install flags: install SHELL=/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash
make: Nothing to be done for 'install'.
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5c39yfcdn3x9qw7fi0h1g0764b0iqsq8-qtbitcointrader-1.40.13
postPatchMkspecs
postPatchMkspecs
/nix/store/5c39yfcdn3x9qw7fi0h1g0764b0iqsq8-qtbitcointrader-1.40.13
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbacklight: 1.2.1 -> 1.2.2
Date: Fri, 06 Jul 2018 09:20:28 +0000
Message-ID: <43101.c402979085@nixpkgs.nixlore.dev>
In-Reply-To: <43101@nixpkgs.nixlore.dev>
References: <43101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43101#issuecomment-402979085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43101&attempt_id=1fac0ea3-0410-4fdf-be1f-0e00ab85cc55)

Attempted: xorg.xbacklight

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-xbacklight-1.2.2.drv-0/xbacklight-1.2.2'
make[1]: Leaving directory '/private/tmp/nix-build-xbacklight-1.2.2.drv-0/xbacklight-1.2.2'
propagating requisites
post-installation fixup
gzipping man pages under /nix/store/pwfzml92v10kyy7xsq2gjkp8yavlcf6s-xbacklight-1.2.2/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pwfzml92v10kyy7xsq2gjkp8yavlcf6s-xbacklight-1.2.2/bin
patching script interpreter paths in /nix/store/pwfzml92v10kyy7xsq2gjkp8yavlcf6s-xbacklight-1.2.2
/nix/store/pwfzml92v10kyy7xsq2gjkp8yavlcf6s-xbacklight-1.2.2
```

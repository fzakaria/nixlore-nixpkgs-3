From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fping: 3.16 -> 4.0
Date: Thu, 08 Mar 2018 15:00:38 +0000
Message-ID: <36521.c371512407@nixpkgs.nixlore.dev>
In-Reply-To: <36521@nixpkgs.nixlore.dev>
References: <36521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36521#issuecomment-371512407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36521&attempt_id=614334be-8ab7-401c-864d-729db32014aa)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fping-4.0.drv-0/fping-4.0'
make[1]: Leaving directory '/private/tmp/nix-build-fping-4.0.drv-0/fping-4.0'
post-installation fixup
gzipping man pages under /nix/store/smabwjdwadhcm72k7bfbqnwrd278vyi0-fping-4.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/smabwjdwadhcm72k7bfbqnwrd278vyi0-fping-4.0/sbin
patching script interpreter paths in /nix/store/smabwjdwadhcm72k7bfbqnwrd278vyi0-fping-4.0
moving /nix/store/smabwjdwadhcm72k7bfbqnwrd278vyi0-fping-4.0/sbin/* to /nix/store/smabwjdwadhcm72k7bfbqnwrd278vyi0-fping-4.0/bin
/nix/store/smabwjdwadhcm72k7bfbqnwrd278vyi0-fping-4.0
```

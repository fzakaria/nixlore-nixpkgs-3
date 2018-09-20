From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fping: 4.0 -> 4.1
Date: Thu, 20 Sep 2018 20:58:17 +0000
Message-ID: <47054.c423330949@nixpkgs.nixlore.dev>
In-Reply-To: <47054@nixpkgs.nixlore.dev>
References: <47054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47054#issuecomment-423330949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47054&attempt_id=b4394115-614b-48ee-af2d-af5e62c0f0c8)

Attempted: fping

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fping-4.1.drv-0/fping-4.1'
make[1]: Leaving directory '/private/tmp/nix-build-fping-4.1.drv-0/fping-4.1'
post-installation fixup
gzipping man pages under /nix/store/rbrdb1g50kpzacl6lach0zf987k4wmj8-fping-4.1/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rbrdb1g50kpzacl6lach0zf987k4wmj8-fping-4.1/sbin
patching script interpreter paths in /nix/store/rbrdb1g50kpzacl6lach0zf987k4wmj8-fping-4.1
moving /nix/store/rbrdb1g50kpzacl6lach0zf987k4wmj8-fping-4.1/sbin/* to /nix/store/rbrdb1g50kpzacl6lach0zf987k4wmj8-fping-4.1/bin
/nix/store/rbrdb1g50kpzacl6lach0zf987k4wmj8-fping-4.1
```

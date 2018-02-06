From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diff-pdf: init at 2017-12-30.
Date: Tue, 06 Feb 2018 19:06:06 +0000
Message-ID: <34674.c363530264@nixpkgs.nixlore.dev>
In-Reply-To: <34674@nixpkgs.nixlore.dev>
References: <34674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34674#issuecomment-363530264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34674&attempt_id=ef8c183b-63ab-4bed-b043-ca1e8f03ff83)

Partial log (click to expand)
```
 /nix/store/pvwc2pkr54z8bnh65lmbrz0h5m3pzn2h-coreutils-8.29/bin/mkdir -p '/nix/store/19k7n1mfr9ib5jnajw53pahi5vj39j2r-diff-pdf-2017-12-30/bin'
  /nix/store/pvwc2pkr54z8bnh65lmbrz0h5m3pzn2h-coreutils-8.29/bin/install -c diff-pdf '/nix/store/19k7n1mfr9ib5jnajw53pahi5vj39j2r-diff-pdf-2017-12-30/bin'
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/private/tmp/nix-build-diff-pdf-2017-12-30.drv-0/source'
glibPreFixupPhase
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/19k7n1mfr9ib5jnajw53pahi5vj39j2r-diff-pdf-2017-12-30/bin
patching script interpreter paths in /nix/store/19k7n1mfr9ib5jnajw53pahi5vj39j2r-diff-pdf-2017-12-30
/nix/store/19k7n1mfr9ib5jnajw53pahi5vj39j2r-diff-pdf-2017-12-30
```

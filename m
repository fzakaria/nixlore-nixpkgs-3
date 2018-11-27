From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Tue, 27 Nov 2018 05:18:52 +0000
Message-ID: <50900.c441919753@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-441919753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=7f9ae179-80f0-4b18-a050-24bffc5ed775)

Attempted: snakemake

Partial log (click to expand)
```
Successfully installed requests-2.19.1
/private/tmp/nix-build-python3.7-requests-2.19.1.drv-0/requests-2.19.1
post-installation fixup
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y9890dc460i5cga2nvllzq11qiw1y954-python3.7-requests-2.19.1/lib
patching script interpreter paths in /nix/store/y9890dc460i5cga2nvllzq11qiw1y954-python3.7-requests-2.19.1
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
pytestcachePhase
cannot build derivation '/nix/store/jadmadlxl58ip1kxqd22xj0dwmkgcxnj-python3.7-snakemake-5.2.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/jadmadlxl58ip1kxqd22xj0dwmkgcxnj-python3.7-snakemake-5.2.2.drv' failed
```

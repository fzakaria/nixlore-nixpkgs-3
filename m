From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 08:48:59 +0000
Message-ID: <45432.c414960224@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-414960224
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A package has already been updated:
```
$ nix build -f . texlive.combined.scheme-full
fixed-output derivation produced path '/nix/store/fna72gc85agnm30gfsiyqm1vrzf8jj2x-gentombow.tar.xz' with sha512 hash '2p6d5kmqahk6k5bv7rc3qiib74368fybr73m97q5xs4znhfwln2pz4ssz8bf18s1zwfk432qqbj7kfn07m75z8d43ayakxzf1c9x2f5' instead of the expected hash '3v79mfjrdw58dh0k6i4qzyanyagr446nw0ksyjap189vla4jl40fq1kwc2ms1a5g9vh4s2cxcqambvqqcx78l3vn1h3jgdb3v2hpmb6'
cannot build derivation '/nix/store/i718qswzrfl8ycrm69bylncbfqd5f3ll-texlive-gentombow-2018.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bd94c1rbia4yp26yz0cg4azv3r2hr77n-texlive-combined-full-2018.drv': 1 dependencies couldn't be built
[4 built (1 failed)]
error: build of '/nix/store/bd94c1rbia4yp26yz0cg4azv3r2hr77n-texlive-combined-full-2018.drv' failed
```

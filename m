From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfortran: don't enable Objective-C{,++} on darwin
Date: Wed, 10 Oct 2018 23:59:39 +0000
Message-ID: <48184.c428772031@nixpkgs.nixlore.dev>
In-Reply-To: <48184@nixpkgs.nixlore.dev>
References: <48184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48184#issuecomment-428772031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48184&attempt_id=aab87374-5237-4cda-98bb-a6c5b185e952)

Attempted: gfortran

Partial log (click to expand)
```
cannot build derivation '/nix/store/zl9f4vh65raj120hj625s76fphxm345r-gettext-0.19.8.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/89fcb58xypdqflc2vsfc3mcsgxp840x2-mpfr-4.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/yf9nqiagblg664vynvbk2z1njkv0wp25-perl-5.28.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/nfp8j7y18i72qzaplgwbj05sfk5raaff-which-2.21.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/230cmpx44ins9sqk2qjw8k977jayqsbd-libelf-0.8.13.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hnx3zza2gn16j6y9cqi40gxiykx6k70h-libmpc-1.1.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/h1znfp1jrjndzv4dlb99p6wljr4dm9zv-texinfo-6.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/7mzk7rmywvic9vcjxm279na6qps7aypz-gfortran-7.3.0.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/3zar8z4gzh4cbm7wnalxnv1j0s0la638-gfortran-wrapper-7.3.0.drv': 8 dependencies couldn't be built
error: build of '/nix/store/3zar8z4gzh4cbm7wnalxnv1j0s0la638-gfortran-wrapper-7.3.0.drv' failed
```

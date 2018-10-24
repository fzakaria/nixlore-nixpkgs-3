From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.elpy: 1.9.0 -> 1.25.0
Date: Wed, 24 Oct 2018 15:49:47 +0000
Message-ID: <49030.c432714556@nixpkgs.nixlore.dev>
In-Reply-To: <49030@nixpkgs.nixlore.dev>
References: <49030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49030#issuecomment-432714556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49030&attempt_id=06a4c313-f0e9-4ec6-818d-c4fe76502990)

Attempted: python36Packages.elpy

Partial log (click to expand)
```
Requirement already satisfied: pycodestyle<2.5.0,>=2.4.0 in /nix/store/d2wlzkvaz4fs40x0vk7kadam0wzq5fvb-python3.6-pycodestyle-2.4.0/lib/python3.6/site-packages (from flake8>=2.0->elpy==1.25.0) (2.4.0)
Requirement already satisfied: mccabe<0.7.0,>=0.6.0 in /nix/store/q0ra3j1ikciz310n4v7a9hnyp8r04ick-python3.6-mccabe-0.6.1/lib/python3.6/site-packages (from flake8>=2.0->elpy==1.25.0) (0.6.1)
Installing collected packages: elpy
Successfully installed elpy-1.25.0
/private/tmp/nix-build-python3.6-elpy-1.25.0.drv-0/elpy-1.25.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qzp3a136phjbj172aidqv0mpgaxf49l-python3.6-elpy-1.25.0/lib
patching script interpreter paths in /nix/store/2qzp3a136phjbj172aidqv0mpgaxf49l-python3.6-elpy-1.25.0
/nix/store/2qzp3a136phjbj172aidqv0mpgaxf49l-python3.6-elpy-1.25.0
```

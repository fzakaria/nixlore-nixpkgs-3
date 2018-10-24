From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.python-utils: 2.2.0 -> 2.3.0
Date: Wed, 24 Oct 2018 04:56:36 +0000
Message-ID: <48942.c432512833@nixpkgs.nixlore.dev>
In-Reply-To: <48942@nixpkgs.nixlore.dev>
References: <48942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48942#issuecomment-432512833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48942&attempt_id=dd010f7d-3ec8-4c35-bfa7-2af8735ee265)

Attempted: python36Packages.python-utils

Partial log (click to expand)
```
Processing ./python_utils-2.2.0-py2.py3-none-any.whl
Requirement already satisfied: six in /nix/store/3amg4b41sqz4vjfqyzsbrm8gmqr6skj0-python3.6-six-1.11.0/lib/python3.6/site-packages (from python-utils==2.2.0) (1.11.0)
Installing collected packages: python-utils
Successfully installed python-utils-2.2.0
/private/tmp/nix-build-python3.6-python-utils-2.3.0.drv-0/source
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/00finy9r4s06mbwa6hrxdgccq98wph62-python3.6-python-utils-2.3.0/lib
patching script interpreter paths in /nix/store/00finy9r4s06mbwa6hrxdgccq98wph62-python3.6-python-utils-2.3.0
/nix/store/00finy9r4s06mbwa6hrxdgccq98wph62-python3.6-python-utils-2.3.0
```

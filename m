From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.neovim: 0.2.6 -> 0.3.0
Date: Fri, 09 Nov 2018 05:06:01 +0000
Message-ID: <49980.c437251504@nixpkgs.nixlore.dev>
In-Reply-To: <49980@nixpkgs.nixlore.dev>
References: <49980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49980#issuecomment-437251504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49980&attempt_id=51de1ec0-d8d1-4896-80f3-4a2bba376eb4)

Attempted: python36Packages.neovim

Partial log (click to expand)
```
Requirement already satisfied: msgpack>=0.5.0 in /nix/store/vxzg2ckjk2zvj5prvk9r3217b26gwlc5-python3.6-msgpack-0.5.6/lib/python3.6/site-packages (from neovim==0.3.0) (0.5.6)
Requirement already satisfied: greenlet in /nix/store/r69rkvr6x4x5bvjfv3yxxi8453f696la-python3.6-greenlet-0.4.15/lib/python3.6/site-packages (from neovim==0.3.0) (0.4.15)
Installing collected packages: neovim
Successfully installed neovim-0.3.0
/private/tmp/nix-build-python3.6-neovim-0.3.0.drv-0/neovim-0.3.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpqfm4dkwhrvszllccx3d5bdm35pmvfi-python3.6-neovim-0.3.0/lib
patching script interpreter paths in /nix/store/kpqfm4dkwhrvszllccx3d5bdm35pmvfi-python3.6-neovim-0.3.0
/nix/store/kpqfm4dkwhrvszllccx3d5bdm35pmvfi-python3.6-neovim-0.3.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.moviepy: 0.2.2.11 -> 0.2.3.5
Date: Fri, 09 Nov 2018 05:56:46 +0000
Message-ID: <49986.c437258692@nixpkgs.nixlore.dev>
In-Reply-To: <49986@nixpkgs.nixlore.dev>
References: <49986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49986#issuecomment-437258692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49986&attempt_id=b2edf013-1b93-4c3b-b60e-59fd2c74b84f)

Attempted: python36Packages.moviepy

Partial log (click to expand)
```
Requirement already satisfied: imageio<3.0,>=2.1.2 in /nix/store/077iha76h2x7xxyzw2anm2fcyvbgikpk-python3.6-imageio-2.4.1/lib/python3.6/site-packages (from moviepy==0.2.3.5) (2.4.1)
Requirement already satisfied: tqdm<5.0,>=4.11.2 in /nix/store/mci0wxrp8j00rl11598cid8rsan9b1m5-python3.6-tqdm-4.25.0/lib/python3.6/site-packages (from moviepy==0.2.3.5) (4.25.0)
Requirement already satisfied: pillow in /nix/store/vx360j117sgzx2d8yvk9zww08a32yyix-python3.6-Pillow-5.2.0/lib/python3.6/site-packages (from imageio<3.0,>=2.1.2->moviepy==0.2.3.5) (5.2.0)
Installing collected packages: moviepy
Successfully installed moviepy-0.2.3.5
/private/tmp/nix-build-python3.6-moviepy-0.2.3.5.drv-0/moviepy-0.2.3.5
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/27wfzm7n39cfa34z63h1pbny818ga50b-python3.6-moviepy-0.2.3.5/lib
patching script interpreter paths in /nix/store/27wfzm7n39cfa34z63h1pbny818ga50b-python3.6-moviepy-0.2.3.5
```

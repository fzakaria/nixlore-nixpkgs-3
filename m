From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.image-match: init at 1.1.2
Date: Wed, 18 Jul 2018 08:25:31 +0000
Message-ID: <43723.c405851724@nixpkgs.nixlore.dev>
In-Reply-To: <43723@nixpkgs.nixlore.dev>
References: <43723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43723#issuecomment-405851724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43723&attempt_id=7fe2ce64-4e76-494e-a28f-f12852f4b455)

Attempted: pythonPackages.image-match, python3Packages.image-match

Partial log (click to expand)
```
Processing ./image_match-1.1.2-py3-none-any.whl
Installing collected packages: image-match
Successfully installed image-match-1.1.2
/private/tmp/nix-build-python3.6-image-match-1.1.2.drv-0/source
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2v0s60m06qkgbm0iska585wcjrw9k6qy-python3.6-image-match-1.1.2/lib
patching script interpreter paths in /nix/store/2v0s60m06qkgbm0iska585wcjrw9k6qy-python3.6-image-match-1.1.2
/nix/store/kq70mhdmgqsqk3sq00s2bfb7idf4wbmg-python2.7-image-match-1.1.2
/nix/store/2v0s60m06qkgbm0iska585wcjrw9k6qy-python3.6-image-match-1.1.2
```

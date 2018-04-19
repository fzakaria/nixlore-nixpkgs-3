From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.uproot: init at 2.8.23.
Date: Thu, 19 Apr 2018 07:57:03 +0000
Message-ID: <39120.c382645384@nixpkgs.nixlore.dev>
In-Reply-To: <39120@nixpkgs.nixlore.dev>
References: <39120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39120#issuecomment-382645384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39120&attempt_id=d90e691d-3966-4865-bf6e-bc6a6fce7103)

Attempted: python3.pkgs.uproot

Partial log (click to expand)
```
Processing ./uproot-2.8.16-py3-none-any.whl
Requirement already satisfied: numpy in /nix/store/8jcsbs0m9hklh01mmh2ydnhw1mrgsy6i-python3.6-numpy-1.14.2/lib/python3.6/site-packages (from uproot==2.8.16)
Installing collected packages: uproot
Successfully installed uproot-2.8.16
/private/tmp/nix-build-python3.6-uproot-2.8.16.drv-0/source
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0k4xajqzgiy4rahzi5bz69dsg1mq9xv2-python3.6-uproot-2.8.16/lib
patching script interpreter paths in /nix/store/0k4xajqzgiy4rahzi5bz69dsg1mq9xv2-python3.6-uproot-2.8.16
/nix/store/0k4xajqzgiy4rahzi5bz69dsg1mq9xv2-python3.6-uproot-2.8.16
```

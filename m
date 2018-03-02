From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbep: init at 0.1.0
Date: Fri, 02 Mar 2018 09:23:54 +0000
Message-ID: <36182.c369867205@nixpkgs.nixlore.dev>
In-Reply-To: <36182@nixpkgs.nixlore.dev>
References: <36182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36182#issuecomment-369867205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36182&attempt_id=728b0ad7-3bea-453f-9473-0a2658462397)

Partial log (click to expand)
```
shrinking /nix/store/ivs8icf1ngk99gs86ljpqy2229zlvg9j-rsbep-0.1.0/bin/rsbep_chopper
shrinking /nix/store/ivs8icf1ngk99gs86ljpqy2229zlvg9j-rsbep-0.1.0/bin/rsbep
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ivs8icf1ngk99gs86ljpqy2229zlvg9j-rsbep-0.1.0/bin 
patching script interpreter paths in /nix/store/ivs8icf1ngk99gs86ljpqy2229zlvg9j-rsbep-0.1.0
/nix/store/ivs8icf1ngk99gs86ljpqy2229zlvg9j-rsbep-0.1.0/bin/melt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/ivs8icf1ngk99gs86ljpqy2229zlvg9j-rsbep-0.1.0/bin/poorZFS.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/g91hijypiqyfd1h11lsz0x75aymn3jdn-python-2.7.14-env/bin/python"
/nix/store/ivs8icf1ngk99gs86ljpqy2229zlvg9j-rsbep-0.1.0/bin/freeze.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-rsbep-0.1.0.drv-0 in /nix/store/ivs8icf1ngk99gs86ljpqy2229zlvg9j-rsbep-0.1.0...
/nix/store/ivs8icf1ngk99gs86ljpqy2229zlvg9j-rsbep-0.1.0
```

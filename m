From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.broadlink: init at 0.9
Date: Sat, 03 Nov 2018 14:35:25 +0000
Message-ID: <49645.c435592603@nixpkgs.nixlore.dev>
In-Reply-To: <49645@nixpkgs.nixlore.dev>
References: <49645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49645#issuecomment-435592603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49645&attempt_id=70f876c5-531a-4390-8f1f-71c3a1b31bd7)

Attempted: python2.pkgs.broadlink, python3.pkgs.broadlink

Partial log (click to expand)
```
Successfully installed broadlink-0.9
/build/broadlink-0.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q6vsgj78729zlavgrv0wncv1bg5q4080-python3.6-broadlink-0.9
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q6vsgj78729zlavgrv0wncv1bg5q4080-python3.6-broadlink-0.9/lib
patching script interpreter paths in /nix/store/q6vsgj78729zlavgrv0wncv1bg5q4080-python3.6-broadlink-0.9
checking for references to /build in /nix/store/q6vsgj78729zlavgrv0wncv1bg5q4080-python3.6-broadlink-0.9...
/nix/store/aqrq7zy9azg8ahdn4vsi1m8pddzrzglb-python2.7-broadlink-0.9
/nix/store/q6vsgj78729zlavgrv0wncv1bg5q4080-python3.6-broadlink-0.9
```

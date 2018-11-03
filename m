From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.broadlink: init at 0.9
Date: Sat, 03 Nov 2018 14:35:49 +0000
Message-ID: <49645.c435592624@nixpkgs.nixlore.dev>
In-Reply-To: <49645@nixpkgs.nixlore.dev>
References: <49645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49645#issuecomment-435592624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49645&attempt_id=6d5f013f-89ed-49fa-8ef9-75abe8299e2e)

Attempted: python2.pkgs.broadlink, python3.pkgs.broadlink

Partial log (click to expand)
```
Successfully installed broadlink-0.9
/build/broadlink-0.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/755x52gxl80vz27rdhswdyd98nwjhp7j-python3.6-broadlink-0.9
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/755x52gxl80vz27rdhswdyd98nwjhp7j-python3.6-broadlink-0.9/lib
patching script interpreter paths in /nix/store/755x52gxl80vz27rdhswdyd98nwjhp7j-python3.6-broadlink-0.9
checking for references to /build in /nix/store/755x52gxl80vz27rdhswdyd98nwjhp7j-python3.6-broadlink-0.9...
/nix/store/vm3jr7r8lh49lqakqqh1l0cpfvh651rh-python2.7-broadlink-0.9
/nix/store/755x52gxl80vz27rdhswdyd98nwjhp7j-python3.6-broadlink-0.9
```

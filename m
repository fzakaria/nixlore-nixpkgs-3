From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioprocessing: init at 1.0.1
Date: Mon, 29 Oct 2018 11:18:30 +0000
Message-ID: <49170.c433874261@nixpkgs.nixlore.dev>
In-Reply-To: <49170@nixpkgs.nixlore.dev>
References: <49170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49170#issuecomment-433874261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49170&attempt_id=a242e600-1e2a-4fcb-9e64-04dfe53e694a)

Attempted: python3.pkgs.aioprocessing

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.aioprocessing

Partial log (click to expand)
```
Installing collected packages: aioprocessing
Successfully installed aioprocessing-1.0.1
/build/aioprocessing-1.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gnziy4bn79a7ff3aifwbk81layw3pj09-python3.6-aioprocessing-1.0.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gnziy4bn79a7ff3aifwbk81layw3pj09-python3.6-aioprocessing-1.0.1/lib
patching script interpreter paths in /nix/store/gnziy4bn79a7ff3aifwbk81layw3pj09-python3.6-aioprocessing-1.0.1
checking for references to /build in /nix/store/gnziy4bn79a7ff3aifwbk81layw3pj09-python3.6-aioprocessing-1.0.1...
/nix/store/gnziy4bn79a7ff3aifwbk81layw3pj09-python3.6-aioprocessing-1.0.1
```

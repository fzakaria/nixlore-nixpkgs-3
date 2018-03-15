From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.0.1 -> 6.1.0
Date: Thu, 15 Mar 2018 08:43:14 +0000
Message-ID: <37080.c373301529@nixpkgs.nixlore.dev>
In-Reply-To: <37080@nixpkgs.nixlore.dev>
References: <37080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37080#issuecomment-373301529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37080&attempt_id=9d09dc13-9fd8-4098-86d4-77a1b01c6f1c)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qh8xnf46qfyijvskdznwl08r6js4wg7y-pmd-6.1.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qh8xnf46qfyijvskdznwl08r6js4wg7y-pmd-6.1.0/lib  /nix/store/qh8xnf46qfyijvskdznwl08r6js4wg7y-pmd-6.1.0/bin 
patching script interpreter paths in /nix/store/qh8xnf46qfyijvskdznwl08r6js4wg7y-pmd-6.1.0
/nix/store/qh8xnf46qfyijvskdznwl08r6js4wg7y-pmd-6.1.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-pmd-6.1.0.drv-0 in /nix/store/qh8xnf46qfyijvskdznwl08r6js4wg7y-pmd-6.1.0...
/nix/store/qh8xnf46qfyijvskdznwl08r6js4wg7y-pmd-6.1.0
```

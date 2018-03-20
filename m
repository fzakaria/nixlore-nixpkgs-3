From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Tue, 20 Mar 2018 17:09:55 +0000
Message-ID: <36978.c374679515@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-374679515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36978&attempt_id=03f7f0df-d71b-468a-9000-8dcb2a8d574d)

Attempted: selinux-sandbox

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qnqjfzw4fyr8pcspv3rdnfcplyda9dcr-selinux-sandbox-2.7/bin  /nix/store/qnqjfzw4fyr8pcspv3rdnfcplyda9dcr-selinux-sandbox-2.7/sbin
patching script interpreter paths in /nix/store/qnqjfzw4fyr8pcspv3rdnfcplyda9dcr-selinux-sandbox-2.7
/nix/store/qnqjfzw4fyr8pcspv3rdnfcplyda9dcr-selinux-sandbox-2.7/share/sandbox/start: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python -Es"
/nix/store/qnqjfzw4fyr8pcspv3rdnfcplyda9dcr-selinux-sandbox-2.7/share/sandbox/sandboxX.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/qnqjfzw4fyr8pcspv3rdnfcplyda9dcr-selinux-sandbox-2.7/bin/sandbox: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python -Es"
checking for references to /tmp/nix-build-selinux-sandbox-2.7.drv-0 in /nix/store/qnqjfzw4fyr8pcspv3rdnfcplyda9dcr-selinux-sandbox-2.7...
moving /nix/store/qnqjfzw4fyr8pcspv3rdnfcplyda9dcr-selinux-sandbox-2.7/sbin/* to /nix/store/qnqjfzw4fyr8pcspv3rdnfcplyda9dcr-selinux-sandbox-2.7/bin
wrapping `/nix/store/qnqjfzw4fyr8pcspv3rdnfcplyda9dcr-selinux-sandbox-2.7/bin/sandbox'...
/nix/store/qnqjfzw4fyr8pcspv3rdnfcplyda9dcr-selinux-sandbox-2.7
```

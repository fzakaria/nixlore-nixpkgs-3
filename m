From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: update and add libnl support
Date: Fri, 10 Aug 2018 10:53:52 +0000
Message-ID: <44861.c412048992@nixpkgs.nixlore.dev>
In-Reply-To: <44861@nixpkgs.nixlore.dev>
References: <44861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44861#issuecomment-412048992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44861&attempt_id=b06c49cf-8c0f-4fa2-9c97-e707b060624d)

Attempted: polybar

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kgm4jii9kc5sjwvcw4nzzicp0ajky0q2-polybar-3.2.1
shrinking /nix/store/kgm4jii9kc5sjwvcw4nzzicp0ajky0q2-polybar-3.2.1/bin/polybar-msg
shrinking /nix/store/kgm4jii9kc5sjwvcw4nzzicp0ajky0q2-polybar-3.2.1/bin/polybar
gzipping man pages under /nix/store/kgm4jii9kc5sjwvcw4nzzicp0ajky0q2-polybar-3.2.1/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kgm4jii9kc5sjwvcw4nzzicp0ajky0q2-polybar-3.2.1/bin 
patching script interpreter paths in /nix/store/kgm4jii9kc5sjwvcw4nzzicp0ajky0q2-polybar-3.2.1
checking for references to /tmp/nix-build-polybar-3.2.1.drv-0 in /nix/store/kgm4jii9kc5sjwvcw4nzzicp0ajky0q2-polybar-3.2.1...
/nix/store/kgm4jii9kc5sjwvcw4nzzicp0ajky0q2-polybar-3.2.1
```

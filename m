From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.1.0 -> 1.2.1
Date: Tue, 19 Jun 2018 21:09:20 +0000
Message-ID: <42274.c398546753@nixpkgs.nixlore.dev>
In-Reply-To: <42274@nixpkgs.nixlore.dev>
References: <42274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42274#issuecomment-398546753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42274&attempt_id=0770dba5-2ac1-4168-a33c-e282be31f967)

Attempted: fwup

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3s224sym5k1x127cdw3325viz8ra5ayk-fwup-1.2.1
shrinking /nix/store/3s224sym5k1x127cdw3325viz8ra5ayk-fwup-1.2.1/bin/fwup
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3s224sym5k1x127cdw3325viz8ra5ayk-fwup-1.2.1/bin
patching script interpreter paths in /nix/store/3s224sym5k1x127cdw3325viz8ra5ayk-fwup-1.2.1
/nix/store/3s224sym5k1x127cdw3325viz8ra5ayk-fwup-1.2.1/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/3s224sym5k1x127cdw3325viz8ra5ayk-fwup-1.2.1...
/nix/store/3s224sym5k1x127cdw3325viz8ra5ayk-fwup-1.2.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencryptoki: 3.8.1 -> 3.8.2
Date: Wed, 28 Feb 2018 08:27:03 +0000
Message-ID: <35933.c369158171@nixpkgs.nixlore.dev>
In-Reply-To: <35933@nixpkgs.nixlore.dev>
References: <35933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35933#issuecomment-369158171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35933&attempt_id=7bea49ab-39ce-4f02-a09c-186ea0c634af)

Partial log (click to expand)
```
shrinking /nix/store/pb80rr898gq0549zgbygl8dfplvw0lbn-opencryptoki-3.8.2/lib/opencryptoki/stdll/libpkcs11_sw.so.0.0.0
shrinking /nix/store/pb80rr898gq0549zgbygl8dfplvw0lbn-opencryptoki-3.8.2/lib/opencryptoki/libopencryptoki.so.0.0.0
gzipping man pages under /nix/store/pb80rr898gq0549zgbygl8dfplvw0lbn-opencryptoki-3.8.2/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pb80rr898gq0549zgbygl8dfplvw0lbn-opencryptoki-3.8.2/lib  /nix/store/pb80rr898gq0549zgbygl8dfplvw0lbn-opencryptoki-3.8.2/sbin
patching script interpreter paths in /nix/store/pb80rr898gq0549zgbygl8dfplvw0lbn-opencryptoki-3.8.2
/nix/store/pb80rr898gq0549zgbygl8dfplvw0lbn-opencryptoki-3.8.2/etc/rc.d/init.d/pkcsslotd: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/pb80rr898gq0549zgbygl8dfplvw0lbn-opencryptoki-3.8.2...
moving /nix/store/pb80rr898gq0549zgbygl8dfplvw0lbn-opencryptoki-3.8.2/sbin/* to /nix/store/pb80rr898gq0549zgbygl8dfplvw0lbn-opencryptoki-3.8.2/bin
/nix/store/pb80rr898gq0549zgbygl8dfplvw0lbn-opencryptoki-3.8.2
```

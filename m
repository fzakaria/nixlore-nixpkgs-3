From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m17n_lib: 1.7.0 -> 1.8.0
Date: Wed, 21 Mar 2018 00:45:01 +0000
Message-ID: <37508.c374805069@nixpkgs.nixlore.dev>
In-Reply-To: <37508@nixpkgs.nixlore.dev>
References: <37508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37508#issuecomment-374805069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37508&attempt_id=a584457a-5d86-4dab-93a5-1da5d63dc0a3)

Attempted: m17n_lib

Partial log (click to expand)
```
shrinking /nix/store/rm6d129bp4qa0hkv57b3vl0bxalfbs2k-m17n-lib-1.8.0/lib/libm17n-gui.so.0.4.2
shrinking /nix/store/rm6d129bp4qa0hkv57b3vl0bxalfbs2k-m17n-lib-1.8.0/lib/libm17n-flt.so.0.4.2
shrinking /nix/store/rm6d129bp4qa0hkv57b3vl0bxalfbs2k-m17n-lib-1.8.0/lib/libm17n.so.0.4.2
shrinking /nix/store/rm6d129bp4qa0hkv57b3vl0bxalfbs2k-m17n-lib-1.8.0/lib/libm17n-core.so.0.4.2
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rm6d129bp4qa0hkv57b3vl0bxalfbs2k-m17n-lib-1.8.0/lib  /nix/store/rm6d129bp4qa0hkv57b3vl0bxalfbs2k-m17n-lib-1.8.0/bin
patching script interpreter paths in /nix/store/rm6d129bp4qa0hkv57b3vl0bxalfbs2k-m17n-lib-1.8.0
/nix/store/rm6d129bp4qa0hkv57b3vl0bxalfbs2k-m17n-lib-1.8.0/bin/m17n-config: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rm6d129bp4qa0hkv57b3vl0bxalfbs2k-m17n-lib-1.8.0...
/nix/store/rm6d129bp4qa0hkv57b3vl0bxalfbs2k-m17n-lib-1.8.0
```

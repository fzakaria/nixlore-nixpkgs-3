From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soxr: 0.1.2 -> 0.1.3
Date: Fri, 09 Mar 2018 21:26:54 +0000
Message-ID: <36695.c371949734@nixpkgs.nixlore.dev>
In-Reply-To: <36695@nixpkgs.nixlore.dev>
References: <36695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36695#issuecomment-371949734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36695&attempt_id=d4cf8367-953b-4f88-8a4a-8e04ec03190f)

Partial log (click to expand)
```
shrinking /nix/store/xha3lqqwbf5y7pcws67zmh0nmcgfq6sk-soxr-0.1.3/lib/libsoxr.so.0.1.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xha3lqqwbf5y7pcws67zmh0nmcgfq6sk-soxr-0.1.3/lib
patching script interpreter paths in /nix/store/xha3lqqwbf5y7pcws67zmh0nmcgfq6sk-soxr-0.1.3
checking for references to /build in /nix/store/xha3lqqwbf5y7pcws67zmh0nmcgfq6sk-soxr-0.1.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/aqvbm2nh0wqqrrjxswf1i9c5cwljis1a-soxr-0.1.3-doc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/aqvbm2nh0wqqrrjxswf1i9c5cwljis1a-soxr-0.1.3-doc
checking for references to /build in /nix/store/aqvbm2nh0wqqrrjxswf1i9c5cwljis1a-soxr-0.1.3-doc...
/nix/store/xha3lqqwbf5y7pcws67zmh0nmcgfq6sk-soxr-0.1.3
```

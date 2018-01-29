From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.0.8 -> 4.1.1
Date: Mon, 29 Jan 2018 00:20:19 +0000
Message-ID: <34367.r92072277@nixpkgs.nixlore.dev>
In-Reply-To: <34367@nixpkgs.nixlore.dev>
References: <34367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34367#pullrequestreview-92072277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34367)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5rn01vrk9mzggn0hzpl2dhv8d159xns2-pdns-recursor-4.1.1
shrinking /nix/store/5rn01vrk9mzggn0hzpl2dhv8d159xns2-pdns-recursor-4.1.1/sbin/pdns_recursor
shrinking /nix/store/5rn01vrk9mzggn0hzpl2dhv8d159xns2-pdns-recursor-4.1.1/bin/rec_control
gzipping man pages under /nix/store/5rn01vrk9mzggn0hzpl2dhv8d159xns2-pdns-recursor-4.1.1/share/man/
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5rn01vrk9mzggn0hzpl2dhv8d159xns2-pdns-recursor-4.1.1/bin  /nix/store/5rn01vrk9mzggn0hzpl2dhv8d159xns2-pdns-recursor-4.1.1/sbin
patching script interpreter paths in /nix/store/5rn01vrk9mzggn0hzpl2dhv8d159xns2-pdns-recursor-4.1.1
checking for references to /build in /nix/store/5rn01vrk9mzggn0hzpl2dhv8d159xns2-pdns-recursor-4.1.1...
moving /nix/store/5rn01vrk9mzggn0hzpl2dhv8d159xns2-pdns-recursor-4.1.1/sbin/* to /nix/store/5rn01vrk9mzggn0hzpl2dhv8d159xns2-pdns-recursor-4.1.1/bin
/nix/store/5rn01vrk9mzggn0hzpl2dhv8d159xns2-pdns-recursor-4.1.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.6.8 -> 1.7.0
Date: Mon, 19 Mar 2018 02:35:40 +0000
Message-ID: <37340.c374084514@nixpkgs.nixlore.dev>
In-Reply-To: <37340@nixpkgs.nixlore.dev>
References: <37340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37340#issuecomment-374084514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37340&attempt_id=b08bbebe-b8d4-4a50-9f28-8302ed5b377f)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i0d87jhzwrbz60rnj06w5kvv33fkzqb0-unbound-1.7.0-lib/lib
patching script interpreter paths in /nix/store/i0d87jhzwrbz60rnj06w5kvv33fkzqb0-unbound-1.7.0-lib
checking for references to /build in /nix/store/i0d87jhzwrbz60rnj06w5kvv33fkzqb0-unbound-1.7.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/gnmknmj8x41vsa987mzxc89w272q8l9v-unbound-1.7.0-man
gzipping man pages under /nix/store/gnmknmj8x41vsa987mzxc89w272q8l9v-unbound-1.7.0-man/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/gnmknmj8x41vsa987mzxc89w272q8l9v-unbound-1.7.0-man
checking for references to /build in /nix/store/gnmknmj8x41vsa987mzxc89w272q8l9v-unbound-1.7.0-man...
/nix/store/c8vdg0l5qfjcqf21rw8ks2gb5bwcidxy-unbound-1.7.0
```

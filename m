From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaosd: init at 0.2.7-9-g177589f
Date: Sat, 13 Oct 2018 22:29:20 +0000
Message-ID: <48338.c429580546@nixpkgs.nixlore.dev>
In-Reply-To: <48338@nixpkgs.nixlore.dev>
References: <48338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48338#issuecomment-429580546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48338&attempt_id=8646ebc2-7c8d-456e-83c8-f34e76e064fa)

Attempted: libaosd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rk62ny0bazch34pdf40mi8n2aqipyix5-libaosd-0.2.7-9-g177589f
shrinking /nix/store/rk62ny0bazch34pdf40mi8n2aqipyix5-libaosd-0.2.7-9-g177589f/bin/aosd_cat
shrinking /nix/store/rk62ny0bazch34pdf40mi8n2aqipyix5-libaosd-0.2.7-9-g177589f/lib/libaosd-text.so.2.0.0
shrinking /nix/store/rk62ny0bazch34pdf40mi8n2aqipyix5-libaosd-0.2.7-9-g177589f/lib/libaosd.so.2.0.0
gzipping man pages under /nix/store/rk62ny0bazch34pdf40mi8n2aqipyix5-libaosd-0.2.7-9-g177589f/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rk62ny0bazch34pdf40mi8n2aqipyix5-libaosd-0.2.7-9-g177589f/lib  /nix/store/rk62ny0bazch34pdf40mi8n2aqipyix5-libaosd-0.2.7-9-g177589f/bin
patching script interpreter paths in /nix/store/rk62ny0bazch34pdf40mi8n2aqipyix5-libaosd-0.2.7-9-g177589f
checking for references to /build in /nix/store/rk62ny0bazch34pdf40mi8n2aqipyix5-libaosd-0.2.7-9-g177589f...
/nix/store/rk62ny0bazch34pdf40mi8n2aqipyix5-libaosd-0.2.7-9-g177589f
```

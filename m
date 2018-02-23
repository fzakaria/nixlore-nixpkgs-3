From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix CUPS socket path to be default /var/run/cups/cups.sock
Date: Fri, 23 Feb 2018 11:30:09 +0000
Message-ID: <35390.c367984837@nixpkgs.nixlore.dev>
In-Reply-To: <35390@nixpkgs.nixlore.dev>
References: <35390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35390#issuecomment-367984837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35390&attempt_id=82c3a3eb-52c0-4c77-94ad-282c91e5c9a8)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4mr2rgzk5z2ksgdybrs8fq83mjqmcmxl-cups-2.2.6-dev/bin
patching script interpreter paths in /nix/store/4mr2rgzk5z2ksgdybrs8fq83mjqmcmxl-cups-2.2.6-dev
/nix/store/4mr2rgzk5z2ksgdybrs8fq83mjqmcmxl-cups-2.2.6-dev/bin/cups-config: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/4mr2rgzk5z2ksgdybrs8fq83mjqmcmxl-cups-2.2.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/c31z46n3jsy3lwmm5z0sqx2a8jcay6la-cups-2.2.6-man
gzipping man pages under /nix/store/c31z46n3jsy3lwmm5z0sqx2a8jcay6la-cups-2.2.6-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/c31z46n3jsy3lwmm5z0sqx2a8jcay6la-cups-2.2.6-man
checking for references to /build in /nix/store/c31z46n3jsy3lwmm5z0sqx2a8jcay6la-cups-2.2.6-man...
/nix/store/6rxwxxwzf4qcp5gn2j1g0hwn6l1d7256-cups-2.2.6
```

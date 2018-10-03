From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20180918 -> 0.0.20180925
Date: Wed, 03 Oct 2018 05:16:06 +0000
Message-ID: <47703.c426514266@nixpkgs.nixlore.dev>
In-Reply-To: <47703@nixpkgs.nixlore.dev>
References: <47703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47703#issuecomment-426514266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47703&attempt_id=3455e242-ca9f-45b5-bce9-689732569e10)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2xjb6g01hrz792ksmnjql2v0z8xr314w-wireguard-tools-0.0.20180925
shrinking /nix/store/2xjb6g01hrz792ksmnjql2v0z8xr314w-wireguard-tools-0.0.20180925/bin/wg
gzipping man pages under /nix/store/2xjb6g01hrz792ksmnjql2v0z8xr314w-wireguard-tools-0.0.20180925/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2xjb6g01hrz792ksmnjql2v0z8xr314w-wireguard-tools-0.0.20180925/lib  /nix/store/2xjb6g01hrz792ksmnjql2v0z8xr314w-wireguard-tools-0.0.20180925/bin
patching script interpreter paths in /nix/store/2xjb6g01hrz792ksmnjql2v0z8xr314w-wireguard-tools-0.0.20180925
/nix/store/2xjb6g01hrz792ksmnjql2v0z8xr314w-wireguard-tools-0.0.20180925/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2xjb6g01hrz792ksmnjql2v0z8xr314w-wireguard-tools-0.0.20180925...
/nix/store/2xjb6g01hrz792ksmnjql2v0z8xr314w-wireguard-tools-0.0.20180925
```

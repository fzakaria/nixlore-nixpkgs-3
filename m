From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-what: 1.18 -> 1.19
Date: Thu, 08 Nov 2018 15:44:37 +0000
Message-ID: <49909.c437042498@nixpkgs.nixlore.dev>
In-Reply-To: <49909@nixpkgs.nixlore.dev>
References: <49909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49909#issuecomment-437042498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49909&attempt_id=c034ea40-279c-4156-9882-3d080fcf72b1)

Attempted: virt-what

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m49h0jq5v1ghzk68kqcc4g61fafs7m80-virt-what-1.19
shrinking /nix/store/m49h0jq5v1ghzk68kqcc4g61fafs7m80-virt-what-1.19/libexec/virt-what-cpuid-helper
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m49h0jq5v1ghzk68kqcc4g61fafs7m80-virt-what-1.19/libexec  /nix/store/m49h0jq5v1ghzk68kqcc4g61fafs7m80-virt-what-1.19/sbin
patching script interpreter paths in /nix/store/m49h0jq5v1ghzk68kqcc4g61fafs7m80-virt-what-1.19
/nix/store/m49h0jq5v1ghzk68kqcc4g61fafs7m80-virt-what-1.19/sbin/virt-what: interpreter directive changed from "/bin/sh -" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh -"
checking for references to /build in /nix/store/m49h0jq5v1ghzk68kqcc4g61fafs7m80-virt-what-1.19...
moving /nix/store/m49h0jq5v1ghzk68kqcc4g61fafs7m80-virt-what-1.19/sbin/* to /nix/store/m49h0jq5v1ghzk68kqcc4g61fafs7m80-virt-what-1.19/bin
/nix/store/m49h0jq5v1ghzk68kqcc4g61fafs7m80-virt-what-1.19
```

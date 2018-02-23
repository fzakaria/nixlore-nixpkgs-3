From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180202 -> 0.0.20180218
Date: Fri, 23 Feb 2018 17:23:16 +0000
Message-ID: <35406.c368077850@nixpkgs.nixlore.dev>
In-Reply-To: <35406@nixpkgs.nixlore.dev>
References: <35406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35406#issuecomment-368077850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35406&attempt_id=73952ce9-19f3-41f0-9b70-c8eb4cc1147c)

Partial log (click to expand)
```
  DEPMOD  4.15.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fpr1i1ll4h49ksycdh0knafvzz6mgsrm-wireguard-0.0.20180218
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fpr1i1ll4h49ksycdh0knafvzz6mgsrm-wireguard-0.0.20180218/lib
patching script interpreter paths in /nix/store/fpr1i1ll4h49ksycdh0knafvzz6mgsrm-wireguard-0.0.20180218
checking for references to /build in /nix/store/fpr1i1ll4h49ksycdh0knafvzz6mgsrm-wireguard-0.0.20180218...
/nix/store/62vki4ysh1gpm3v59aagdp0vaxacq0b1-wireguard-0.0.20180218
/nix/store/kkmzwjm2dky7038pbh9wiq7i0pbnqclp-wireguard-0.0.20180218
/nix/store/fpr1i1ll4h49ksycdh0knafvzz6mgsrm-wireguard-0.0.20180218
```

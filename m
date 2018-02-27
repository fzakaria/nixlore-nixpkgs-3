From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libre: 0.5.6 -> 0.5.7
Date: Tue, 27 Feb 2018 06:00:02 +0000
Message-ID: <35799.c368757106@nixpkgs.nixlore.dev>
In-Reply-To: <35799@nixpkgs.nixlore.dev>
References: <35799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35799#issuecomment-368757106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35799&attempt_id=227dfe36-f51c-4360-ab95-29eab88cea18)

Partial log (click to expand)
```
install -m 0644 libre.pc /nix/store/3mjrmw1p7h7wcr6d6w6zzb33kk3bljv6-libre-0.5.7/lib/pkgconfig
install -m 0644 mk/re.mk /nix/store/3mjrmw1p7h7wcr6d6w6zzb33kk3bljv6-libre-0.5.7/share/re
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3mjrmw1p7h7wcr6d6w6zzb33kk3bljv6-libre-0.5.7
shrinking /nix/store/3mjrmw1p7h7wcr6d6w6zzb33kk3bljv6-libre-0.5.7/lib/libre.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3mjrmw1p7h7wcr6d6w6zzb33kk3bljv6-libre-0.5.7/lib
patching script interpreter paths in /nix/store/3mjrmw1p7h7wcr6d6w6zzb33kk3bljv6-libre-0.5.7
checking for references to /build in /nix/store/3mjrmw1p7h7wcr6d6w6zzb33kk3bljv6-libre-0.5.7...
/nix/store/3mjrmw1p7h7wcr6d6w6zzb33kk3bljv6-libre-0.5.7
```

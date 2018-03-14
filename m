From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.4.9 -> 3.5.1
Date: Wed, 14 Mar 2018 23:29:36 +0000
Message-ID: <37039.c373208986@nixpkgs.nixlore.dev>
In-Reply-To: <37039@nixpkgs.nixlore.dev>
References: <37039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37039#issuecomment-373208986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37039&attempt_id=0817fe2e-456f-4133-8bd2-aeaf432f1e21)

Attempted: libsass

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libsass-3.5.1'
make[1]: Leaving directory '/build/libsass-3.5.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rc3sjqb2ymvkd71i0qvjv9f5np13dhia-libsass-3.5.1
shrinking /nix/store/rc3sjqb2ymvkd71i0qvjv9f5np13dhia-libsass-3.5.1/lib/libsass.so.1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rc3sjqb2ymvkd71i0qvjv9f5np13dhia-libsass-3.5.1/lib
patching script interpreter paths in /nix/store/rc3sjqb2ymvkd71i0qvjv9f5np13dhia-libsass-3.5.1
checking for references to /build in /nix/store/rc3sjqb2ymvkd71i0qvjv9f5np13dhia-libsass-3.5.1...
/nix/store/rc3sjqb2ymvkd71i0qvjv9f5np13dhia-libsass-3.5.1
```

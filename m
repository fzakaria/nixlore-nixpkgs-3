From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: 0.9.1 -> 0.9.2
Date: Fri, 09 Mar 2018 07:22:14 +0000
Message-ID: <36611.c371734082@nixpkgs.nixlore.dev>
In-Reply-To: <36611@nixpkgs.nixlore.dev>
References: <36611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36611#issuecomment-371734082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36611&attempt_id=41b76e02-9cf6-4cb6-a7a2-1d37327c1c23)

Partial log (click to expand)
```
 /nix/store/zwa643yj8xw3jfsv1x349qy7d2fbzdz3-coreutils-8.29/bin/install -c -m 644 libstrophe.pc '/nix/store/j8b88dmpjjrrf2w1lxjhb6hs2i0wqc2i-libstrophe-0.9.2/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j8b88dmpjjrrf2w1lxjhb6hs2i0wqc2i-libstrophe-0.9.2
shrinking /nix/store/j8b88dmpjjrrf2w1lxjhb6hs2i0wqc2i-libstrophe-0.9.2/lib/libstrophe.so.0.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j8b88dmpjjrrf2w1lxjhb6hs2i0wqc2i-libstrophe-0.9.2/lib
patching script interpreter paths in /nix/store/j8b88dmpjjrrf2w1lxjhb6hs2i0wqc2i-libstrophe-0.9.2
checking for references to /build in /nix/store/j8b88dmpjjrrf2w1lxjhb6hs2i0wqc2i-libstrophe-0.9.2...
/nix/store/j8b88dmpjjrrf2w1lxjhb6hs2i0wqc2i-libstrophe-0.9.2
```

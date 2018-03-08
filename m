From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gource: 0.47 -> 0.48
Date: Thu, 08 Mar 2018 21:49:01 +0000
Message-ID: <36567.c371636080@nixpkgs.nixlore.dev>
In-Reply-To: <36567@nixpkgs.nixlore.dev>
References: <36567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36567#issuecomment-371636080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36567&attempt_id=ddd82312-66ec-4546-aeea-68b268cdc484)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/gource-0.48'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vn1si8l4rzcfmxvkkx3mj9li1jvs4a31-gource-0.48
shrinking /nix/store/vn1si8l4rzcfmxvkkx3mj9li1jvs4a31-gource-0.48/bin/gource
gzipping man pages under /nix/store/vn1si8l4rzcfmxvkkx3mj9li1jvs4a31-gource-0.48/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vn1si8l4rzcfmxvkkx3mj9li1jvs4a31-gource-0.48/bin
patching script interpreter paths in /nix/store/vn1si8l4rzcfmxvkkx3mj9li1jvs4a31-gource-0.48
checking for references to /build in /nix/store/vn1si8l4rzcfmxvkkx3mj9li1jvs4a31-gource-0.48...
/nix/store/vn1si8l4rzcfmxvkkx3mj9li1jvs4a31-gource-0.48
```

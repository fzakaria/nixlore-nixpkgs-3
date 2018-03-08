From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cminpack: 1.3.4 -> 1.3.6
Date: Thu, 08 Mar 2018 15:24:43 +0000
Message-ID: <36500.c371520210@nixpkgs.nixlore.dev>
In-Reply-To: <36500@nixpkgs.nixlore.dev>
References: <36500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36500#issuecomment-371520210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36500&attempt_id=f4fca26f-6644-41b6-a0f6-a83288dbdc17)

Partial log (click to expand)
```
chmod 644 /nix/store/czp8ijjw9xykmd98yady2i6k8mj6rm9j-cminpack-1.3.6/include/minpack.h
cp cminpack.h /nix/store/czp8ijjw9xykmd98yady2i6k8mj6rm9j-cminpack-1.3.6/include
chmod 644 /nix/store/czp8ijjw9xykmd98yady2i6k8mj6rm9j-cminpack-1.3.6/include/cminpack.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/czp8ijjw9xykmd98yady2i6k8mj6rm9j-cminpack-1.3.6
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/czp8ijjw9xykmd98yady2i6k8mj6rm9j-cminpack-1.3.6/lib
patching script interpreter paths in /nix/store/czp8ijjw9xykmd98yady2i6k8mj6rm9j-cminpack-1.3.6
checking for references to /build in /nix/store/czp8ijjw9xykmd98yady2i6k8mj6rm9j-cminpack-1.3.6...
/nix/store/czp8ijjw9xykmd98yady2i6k8mj6rm9j-cminpack-1.3.6
```

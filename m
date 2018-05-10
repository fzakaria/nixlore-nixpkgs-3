From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Thu, 10 May 2018 21:10:21 +0000
Message-ID: <40040.c388187070@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-388187070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=63b8b68e-ca6b-48cd-90fb-5db46f51bb6a)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
checking for references to /build in /nix/store/69va4a5rv06djxp0xbgz69yijz816ih5-curl-7.59.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/9aiajblymralpnm83595dpn2cxqigxj0-curl-7.59.0-devdoc
gzipping man pages under /nix/store/9aiajblymralpnm83595dpn2cxqigxj0-curl-7.59.0-devdoc/share/man/
patching script interpreter paths in /nix/store/9aiajblymralpnm83595dpn2cxqigxj0-curl-7.59.0-devdoc
checking for references to /build in /nix/store/9aiajblymralpnm83595dpn2cxqigxj0-curl-7.59.0-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/21r9yamxkijzkgq91myni1yvixjqcyyq-curl-7.59.0-debug
patching script interpreter paths in /nix/store/21r9yamxkijzkgq91myni1yvixjqcyyq-curl-7.59.0-debug
checking for references to /build in /nix/store/21r9yamxkijzkgq91myni1yvixjqcyyq-curl-7.59.0-debug...
/nix/store/4gabwknfj1g1gl2l6a9aqfmhxmsc5id2-binutils-wrapper-2.30
/nix/store/i63rczdr4jxi9ggg40i2clizqb3s25gm-gnu-config-2016-12-31
```

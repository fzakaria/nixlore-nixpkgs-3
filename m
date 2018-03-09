From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20170709 -> 20180129
Date: Fri, 09 Mar 2018 05:42:39 +0000
Message-ID: <36606.c371719384@nixpkgs.nixlore.dev>
In-Reply-To: <36606@nixpkgs.nixlore.dev>
References: <36606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36606#issuecomment-371719384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36606&attempt_id=d1877fcc-efb9-4040-bcf5-5cfc6c918a15)

Partial log (click to expand)
```
Not building archive library libdwarf.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/00ss5grps3sh9gkqnxkc4s30jj6a9y07-libdwarf-20180129
shrinking /nix/store/00ss5grps3sh9gkqnxkc4s30jj6a9y07-libdwarf-20180129/lib/libdwarf.so.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/00ss5grps3sh9gkqnxkc4s30jj6a9y07-libdwarf-20180129/lib
patching script interpreter paths in /nix/store/00ss5grps3sh9gkqnxkc4s30jj6a9y07-libdwarf-20180129
checking for references to /build in /nix/store/00ss5grps3sh9gkqnxkc4s30jj6a9y07-libdwarf-20180129...
/nix/store/00ss5grps3sh9gkqnxkc4s30jj6a9y07-libdwarf-20180129
```

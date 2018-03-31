From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdcss: 1.4.1 -> 1.4.2
Date: Sat, 31 Mar 2018 11:27:06 +0000
Message-ID: <38206.c377686273@nixpkgs.nixlore.dev>
In-Reply-To: <38206@nixpkgs.nixlore.dev>
References: <38206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38206#issuecomment-377686273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38206&attempt_id=86872837-6dc8-4e79-8dd5-61c49f739c66)

Attempted: libdvdcss

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 src/dvdcss/dvdcss.h src/dvdcss/version.h '/nix/store/imbrz31i6ga7apkm0fvrgapm9fzha3kl-libdvdcss-1.4.2/include/dvdcss'
make[1]: Leaving directory '/build/libdvdcss-1.4.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/imbrz31i6ga7apkm0fvrgapm9fzha3kl-libdvdcss-1.4.2
shrinking /nix/store/imbrz31i6ga7apkm0fvrgapm9fzha3kl-libdvdcss-1.4.2/lib/libdvdcss.so.2.2.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/imbrz31i6ga7apkm0fvrgapm9fzha3kl-libdvdcss-1.4.2/lib
patching script interpreter paths in /nix/store/imbrz31i6ga7apkm0fvrgapm9fzha3kl-libdvdcss-1.4.2
checking for references to /build in /nix/store/imbrz31i6ga7apkm0fvrgapm9fzha3kl-libdvdcss-1.4.2...
/nix/store/imbrz31i6ga7apkm0fvrgapm9fzha3kl-libdvdcss-1.4.2
```

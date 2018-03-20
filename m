From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdk_aac: 0.1.5 -> 0.1.6
Date: Tue, 20 Mar 2018 09:17:31 +0000
Message-ID: <37423.c374526941@nixpkgs.nixlore.dev>
In-Reply-To: <37423@nixpkgs.nixlore.dev>
References: <37423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37423#issuecomment-374526941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37423&attempt_id=c499e452-b897-46b2-852c-3493887caf4a)

Attempted: fdk_aac

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 fdk-aac.pc '/nix/store/cp8yg64bk9zga197f0npsp23l1w23r1r-fdk-aac-0.1.6/lib/pkgconfig'
make[1]: Leaving directory '/tmp/nix-build-fdk-aac-0.1.6.drv-0/fdk-aac-0.1.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cp8yg64bk9zga197f0npsp23l1w23r1r-fdk-aac-0.1.6
shrinking /nix/store/cp8yg64bk9zga197f0npsp23l1w23r1r-fdk-aac-0.1.6/lib/libfdk-aac.so.1.0.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cp8yg64bk9zga197f0npsp23l1w23r1r-fdk-aac-0.1.6/lib
patching script interpreter paths in /nix/store/cp8yg64bk9zga197f0npsp23l1w23r1r-fdk-aac-0.1.6
checking for references to /tmp/nix-build-fdk-aac-0.1.6.drv-0 in /nix/store/cp8yg64bk9zga197f0npsp23l1w23r1r-fdk-aac-0.1.6...
/nix/store/cp8yg64bk9zga197f0npsp23l1w23r1r-fdk-aac-0.1.6
```

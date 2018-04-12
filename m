From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4rie: init at 20150908
Date: Thu, 12 Apr 2018 17:23:05 +0000
Message-ID: <38797.c380882119@nixpkgs.nixlore.dev>
In-Reply-To: <38797@nixpkgs.nixlore.dev>
References: <38797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38797#issuecomment-380882119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38797&attempt_id=9d23a09a-950d-4d42-be4b-50789d43e784)

Attempted: m4rie

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source/tests'
make[1]: Leaving directory '/build/source/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/snqqszd80cyg0p8zydm2dd4q7drmvg1w-m4rie-20150908
shrinking /nix/store/snqqszd80cyg0p8zydm2dd4q7drmvg1w-m4rie-20150908/lib/libm4rie-0.0.20150908.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/snqqszd80cyg0p8zydm2dd4q7drmvg1w-m4rie-20150908/lib
patching script interpreter paths in /nix/store/snqqszd80cyg0p8zydm2dd4q7drmvg1w-m4rie-20150908
checking for references to /build in /nix/store/snqqszd80cyg0p8zydm2dd4q7drmvg1w-m4rie-20150908...
/nix/store/snqqszd80cyg0p8zydm2dd4q7drmvg1w-m4rie-20150908
```

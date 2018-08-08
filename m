From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.16 -> 1.2.17
Date: Wed, 08 Aug 2018 20:41:09 +0000
Message-ID: <44753.c411545045@nixpkgs.nixlore.dev>
In-Reply-To: <44753@nixpkgs.nixlore.dev>
References: <44753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44753#issuecomment-411545045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44753&attempt_id=e09f4219-fb9d-45b6-9e7b-a3e6c911f5ce)

Attempted: librelp

Partial log (click to expand)
```
make[2]: Leaving directory '/build/librelp-1.2.17'
make[1]: Leaving directory '/build/librelp-1.2.17'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1xavm8k6d5q32s33vjm4agwg04v7k6m7-librelp-1.2.17
shrinking /nix/store/1xavm8k6d5q32s33vjm4agwg04v7k6m7-librelp-1.2.17/lib/librelp.so.0.4.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1xavm8k6d5q32s33vjm4agwg04v7k6m7-librelp-1.2.17/lib
patching script interpreter paths in /nix/store/1xavm8k6d5q32s33vjm4agwg04v7k6m7-librelp-1.2.17
checking for references to /build in /nix/store/1xavm8k6d5q32s33vjm4agwg04v7k6m7-librelp-1.2.17...
/nix/store/1xavm8k6d5q32s33vjm4agwg04v7k6m7-librelp-1.2.17
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 17.3.9 -> 18.0.3
Date: Wed, 09 May 2018 06:43:54 +0000
Message-ID: <40179.c387636933@nixpkgs.nixlore.dev>
In-Reply-To: <40179@nixpkgs.nixlore.dev>
References: <40179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40179#issuecomment-387636933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40179&attempt_id=dc451fb3-40ab-4ea8-8c88-24642ccc4be4)

Attempted: mesa_noglu

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/xpl84rbcgr8kb1bbarfbqybz9qji7vnx-mesa-noglu-18.0.3-drivers/lib
patching script interpreter paths in /nix/store/xpl84rbcgr8kb1bbarfbqybz9qji7vnx-mesa-noglu-18.0.3-drivers
checking for references to /build in /nix/store/xpl84rbcgr8kb1bbarfbqybz9qji7vnx-mesa-noglu-18.0.3-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/syzk907fiql1f8j1yzclc5a333k16yf6-mesa-noglu-18.0.3-osmesa
shrinking /nix/store/syzk907fiql1f8j1yzclc5a333k16yf6-mesa-noglu-18.0.3-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/3j464112pjp8gym60b88glvl2kmsn0ph-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/syzk907fiql1f8j1yzclc5a333k16yf6-mesa-noglu-18.0.3-osmesa/lib
patching script interpreter paths in /nix/store/syzk907fiql1f8j1yzclc5a333k16yf6-mesa-noglu-18.0.3-osmesa
checking for references to /build in /nix/store/syzk907fiql1f8j1yzclc5a333k16yf6-mesa-noglu-18.0.3-osmesa...
/nix/store/54ikvzj4qv1m2yihc7ccbz1055djsclc-mesa-noglu-18.0.3
```

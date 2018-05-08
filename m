From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: better fix for aarch64 bug
Date: Tue, 08 May 2018 20:02:42 +0000
Message-ID: <40151.c387524933@nixpkgs.nixlore.dev>
In-Reply-To: <40151@nixpkgs.nixlore.dev>
References: <40151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40151#issuecomment-387524933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40151&attempt_id=1db2237f-d7a2-4765-8b49-c6c3f414a5b3)

Attempted: sit

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7rlfw19ss2zzjgjb40c6m0py5mrh4yr4-sit-0.3.2
shrinking /nix/store/7rlfw19ss2zzjgjb40c6m0py5mrh4yr4-sit-0.3.2/bin/sit
shrinking /nix/store/7rlfw19ss2zzjgjb40c6m0py5mrh4yr4-sit-0.3.2/bin/sit-web
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7rlfw19ss2zzjgjb40c6m0py5mrh4yr4-sit-0.3.2/bin
patching script interpreter paths in /nix/store/7rlfw19ss2zzjgjb40c6m0py5mrh4yr4-sit-0.3.2
checking for references to /build in /nix/store/7rlfw19ss2zzjgjb40c6m0py5mrh4yr4-sit-0.3.2...
/nix/store/7rlfw19ss2zzjgjb40c6m0py5mrh4yr4-sit-0.3.2
```

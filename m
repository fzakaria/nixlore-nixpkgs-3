From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libxkbcommon:_0.7.2_=E2=86=92_0.8.0?=
Date: Tue, 13 Feb 2018 18:16:44 +0000
Message-ID: <34429.c365355595@nixpkgs.nixlore.dev>
In-Reply-To: <34429@nixpkgs.nixlore.dev>
References: <34429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34429#issuecomment-365355595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34429&attempt_id=643adbc9-8930-4f23-b685-d3dcd16b5089)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y8b0ibk40r0p3nvsy11fvljn5zmqs0wz-libxkbcommon-0.8.0-dev
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y8b0ibk40r0p3nvsy11fvljn5zmqs0wz-libxkbcommon-0.8.0-dev/lib 
patching script interpreter paths in /nix/store/y8b0ibk40r0p3nvsy11fvljn5zmqs0wz-libxkbcommon-0.8.0-dev
checking for references to /tmp/nix-build-libxkbcommon-0.8.0.drv-0 in /nix/store/y8b0ibk40r0p3nvsy11fvljn5zmqs0wz-libxkbcommon-0.8.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/hf33mxg8i99vkpv44agg0fskd0ircxjp-libxkbcommon-0.8.0-doc
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/hf33mxg8i99vkpv44agg0fskd0ircxjp-libxkbcommon-0.8.0-doc
checking for references to /tmp/nix-build-libxkbcommon-0.8.0.drv-0 in /nix/store/hf33mxg8i99vkpv44agg0fskd0ircxjp-libxkbcommon-0.8.0-doc...
/nix/store/a3nkw58hx6v98pz5g7dbgw7n66l9w628-libxkbcommon-0.8.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20181007 -> 0.0.20181018
Date: Tue, 23 Oct 2018 09:46:46 +0000
Message-ID: <48866.c432177403@nixpkgs.nixlore.dev>
In-Reply-To: <48866@nixpkgs.nixlore.dev>
References: <48866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48866#issuecomment-432177403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48866&attempt_id=435e1c59-8487-4d73-aa14-43e9c26b2a4a)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bjyagiibk0fdzlwwlff44d05d6m2g1z4-wireguard-tools-0.0.20181018
shrinking /nix/store/bjyagiibk0fdzlwwlff44d05d6m2g1z4-wireguard-tools-0.0.20181018/bin/wg
gzipping man pages under /nix/store/bjyagiibk0fdzlwwlff44d05d6m2g1z4-wireguard-tools-0.0.20181018/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bjyagiibk0fdzlwwlff44d05d6m2g1z4-wireguard-tools-0.0.20181018/lib  /nix/store/bjyagiibk0fdzlwwlff44d05d6m2g1z4-wireguard-tools-0.0.20181018/bin
patching script interpreter paths in /nix/store/bjyagiibk0fdzlwwlff44d05d6m2g1z4-wireguard-tools-0.0.20181018
/nix/store/bjyagiibk0fdzlwwlff44d05d6m2g1z4-wireguard-tools-0.0.20181018/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bjyagiibk0fdzlwwlff44d05d6m2g1z4-wireguard-tools-0.0.20181018...
/nix/store/bjyagiibk0fdzlwwlff44d05d6m2g1z4-wireguard-tools-0.0.20181018
```

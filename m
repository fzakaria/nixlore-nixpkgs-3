From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.8.3 -> 1.8.4, drop included patch \o/
Date: Fri, 26 Oct 2018 18:56:40 +0000
Message-ID: <49177.c433510121@nixpkgs.nixlore.dev>
In-Reply-To: <49177@nixpkgs.nixlore.dev>
References: <49177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49177#issuecomment-433510121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49177&attempt_id=9f5948e6-2996-4902-a537-c8082c9a9748)

Attempted: libgcrypt

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0y1r5z9ycz11a9v4w39l69mf08k2a9w9-libgcrypt-1.8.4-dev/bin
patching script interpreter paths in /nix/store/0y1r5z9ycz11a9v4w39l69mf08k2a9w9-libgcrypt-1.8.4-dev
/nix/store/0y1r5z9ycz11a9v4w39l69mf08k2a9w9-libgcrypt-1.8.4-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0y1r5z9ycz11a9v4w39l69mf08k2a9w9-libgcrypt-1.8.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/yamaps3b10k1rzggdh7czasn9vm66nvr-libgcrypt-1.8.4-info
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yamaps3b10k1rzggdh7czasn9vm66nvr-libgcrypt-1.8.4-info
checking for references to /build in /nix/store/yamaps3b10k1rzggdh7czasn9vm66nvr-libgcrypt-1.8.4-info...
/nix/store/47jqqbc0cnf34z0cw88fs6y0qcaill5v-libgcrypt-1.8.4
```

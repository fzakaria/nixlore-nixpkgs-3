From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Sun, 11 Nov 2018 00:03:46 +0000
Message-ID: <50212.c437631806@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-437631806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=6153ffeb-238d-444a-857d-e72e05ac3d95)

Attempted: libxml2, talloc, unscd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/isbgw2kd3gqbrr05l24562zva9qssz57-unscd-0.53
shrinking /nix/store/isbgw2kd3gqbrr05l24562zva9qssz57-unscd-0.53/bin/nscd
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/isbgw2kd3gqbrr05l24562zva9qssz57-unscd-0.53/bin
patching script interpreter paths in /nix/store/isbgw2kd3gqbrr05l24562zva9qssz57-unscd-0.53
checking for references to /build in /nix/store/isbgw2kd3gqbrr05l24562zva9qssz57-unscd-0.53...
/nix/store/h73hfs1kkr9r8zr8rgjzivdc2ff0azdq-libxml2-2.9.8-bin
/nix/store/h50z2qsy9mpl3swqp5pzwp0q6nblc83a-talloc-2.1.14
/nix/store/isbgw2kd3gqbrr05l24562zva9qssz57-unscd-0.53
```

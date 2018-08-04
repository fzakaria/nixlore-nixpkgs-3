From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 238 -> 239
Date: Sat, 04 Aug 2018 16:11:20 +0000
Message-ID: <44451.c410459835@nixpkgs.nixlore.dev>
In-Reply-To: <44451@nixpkgs.nixlore.dev>
References: <44451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44451#issuecomment-410459835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44451&attempt_id=48c884a6-07a5-4744-b4f6-46245598530a)

Attempted: systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/55c10hb3j8b7nh6wdhpyhsr2byl3fp9x-systemd-239-man/share/man/
strip is /nix/store/9j0pcdyfj2lmp9p4532h9n8wzrj1ms8p-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/55c10hb3j8b7nh6wdhpyhsr2byl3fp9x-systemd-239-man
checking for references to /build in /nix/store/55c10hb3j8b7nh6wdhpyhsr2byl3fp9x-systemd-239-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/yfl943xhiks3xhn2szyacfc632768p8n-systemd-239-dev
strip is /nix/store/9j0pcdyfj2lmp9p4532h9n8wzrj1ms8p-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yfl943xhiks3xhn2szyacfc632768p8n-systemd-239-dev/lib
patching script interpreter paths in /nix/store/yfl943xhiks3xhn2szyacfc632768p8n-systemd-239-dev
checking for references to /build in /nix/store/yfl943xhiks3xhn2szyacfc632768p8n-systemd-239-dev...
/nix/store/mzkfn3x0fs09qmhfj5n3cp2cy1w10whl-systemd-239
```

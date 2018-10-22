From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Mon, 22 Oct 2018 22:06:18 +0000
Message-ID: <48829.c432007408@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#issuecomment-432007408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48829&attempt_id=367dea74-53f9-4478-a91d-4364fdb32e89)

Attempted: meson, systemd

The following builds were skipped because they don't evaluate on x86_64-linux: sway-beta

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kzbzk5kkz7mglq5y3bwqzc4zg48h3l2v-systemd-239-man
checking for references to /build in /nix/store/kzbzk5kkz7mglq5y3bwqzc4zg48h3l2v-systemd-239-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/5fs449agnxzk2dr7051msip1f37kh749-systemd-239-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5fs449agnxzk2dr7051msip1f37kh749-systemd-239-dev/lib
patching script interpreter paths in /nix/store/5fs449agnxzk2dr7051msip1f37kh749-systemd-239-dev
checking for references to /build in /nix/store/5fs449agnxzk2dr7051msip1f37kh749-systemd-239-dev...
/nix/store/jh1iv0kwkzj2xyk8bzrky5w2w3fxxbcq-meson-0.48.1
/nix/store/bx212xnhzmwjnbzb5vqzhmrm9aimspz8-systemd-239
```

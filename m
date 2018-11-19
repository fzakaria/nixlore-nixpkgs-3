From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018.3 -> 2018.4
Date: Mon, 19 Nov 2018 15:06:20 +0000
Message-ID: <50734.c439923954@nixpkgs.nixlore.dev>
In-Reply-To: <50734@nixpkgs.nixlore.dev>
References: <50734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50734#issuecomment-439923954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50734&attempt_id=75a4e1a9-1f42-484c-a4e4-2adb0ae6e872)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/2c78mrfnmf8hfl81mwdwmqp759d640l3-gromacs-2018.4/bin/gmx-completion-gmx.bash
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2c78mrfnmf8hfl81mwdwmqp759d640l3-gromacs-2018.4
shrinking /nix/store/2c78mrfnmf8hfl81mwdwmqp759d640l3-gromacs-2018.4/bin/gmx
shrinking /nix/store/2c78mrfnmf8hfl81mwdwmqp759d640l3-gromacs-2018.4/lib/libgromacs.so.3.4.0
gzipping man pages under /nix/store/2c78mrfnmf8hfl81mwdwmqp759d640l3-gromacs-2018.4/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2c78mrfnmf8hfl81mwdwmqp759d640l3-gromacs-2018.4/lib  /nix/store/2c78mrfnmf8hfl81mwdwmqp759d640l3-gromacs-2018.4/bin
patching script interpreter paths in /nix/store/2c78mrfnmf8hfl81mwdwmqp759d640l3-gromacs-2018.4
checking for references to /build in /nix/store/2c78mrfnmf8hfl81mwdwmqp759d640l3-gromacs-2018.4...
```

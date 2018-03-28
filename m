From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable EFI support on AArch64
Date: Wed, 28 Mar 2018 12:57:45 +0000
Message-ID: <37996.c376876890@nixpkgs.nixlore.dev>
In-Reply-To: <37996@nixpkgs.nixlore.dev>
References: <37996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37996#issuecomment-376876890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37996&attempt_id=aaa0e22e-f2e0-4b3b-b62f-0af5f3ca796c)

Attempted: systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/v3kin5ggg081brqnlw5gwnjidmgpi53h-systemd-238-man/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v3kin5ggg081brqnlw5gwnjidmgpi53h-systemd-238-man
checking for references to /build in /nix/store/v3kin5ggg081brqnlw5gwnjidmgpi53h-systemd-238-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/4qn5zxpvp2gjq565crcrw5q4cc2fsf68-systemd-238-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4qn5zxpvp2gjq565crcrw5q4cc2fsf68-systemd-238-dev/lib
patching script interpreter paths in /nix/store/4qn5zxpvp2gjq565crcrw5q4cc2fsf68-systemd-238-dev
checking for references to /build in /nix/store/4qn5zxpvp2gjq565crcrw5q4cc2fsf68-systemd-238-dev...
/nix/store/kbg9l4d2di3pbdsygcrxk2y5j6ggn1bq-systemd-238
```

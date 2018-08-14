From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-shell: 0.9.6.7 -> 0.9.6.8
Date: Tue, 14 Aug 2018 18:10:18 +0000
Message-ID: <45034.c412965150@nixpkgs.nixlore.dev>
In-Reply-To: <45034@nixpkgs.nixlore.dev>
References: <45034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45034#issuecomment-412965150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45034&attempt_id=b8d724b7-d645-47a0-8da3-14ca917aabac)

Attempted: translate-shell

Partial log (click to expand)
```
[OK] translate-shell installed.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9an3qlv9whbmmbjxp0yynmvplwp2xy25-translate-shell-0.9.6.8
gzipping man pages under /nix/store/9an3qlv9whbmmbjxp0yynmvplwp2xy25-translate-shell-0.9.6.8/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9an3qlv9whbmmbjxp0yynmvplwp2xy25-translate-shell-0.9.6.8/bin
patching script interpreter paths in /nix/store/9an3qlv9whbmmbjxp0yynmvplwp2xy25-translate-shell-0.9.6.8
/nix/store/9an3qlv9whbmmbjxp0yynmvplwp2xy25-translate-shell-0.9.6.8/bin/.trans-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/9an3qlv9whbmmbjxp0yynmvplwp2xy25-translate-shell-0.9.6.8...
/nix/store/9an3qlv9whbmmbjxp0yynmvplwp2xy25-translate-shell-0.9.6.8
```

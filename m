From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_wrapper: 1.1.3 -> 1.1.5
Date: Fri, 09 Nov 2018 14:15:56 +0000
Message-ID: <50023.c437371828@nixpkgs.nixlore.dev>
In-Reply-To: <50023@nixpkgs.nixlore.dev>
References: <50023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50023#issuecomment-437371828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50023&attempt_id=929650dd-002c-41ee-bfd7-e01f1a1cbf8b)

Attempted: nss_wrapper

Partial log (click to expand)
```
-- Installing: /nix/store/c40l7digycryw1xk4l325qbn3303iqcr-nss_wrapper-1.1.5/share/man/man1/nss_wrapper.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c40l7digycryw1xk4l325qbn3303iqcr-nss_wrapper-1.1.5
shrinking /nix/store/c40l7digycryw1xk4l325qbn3303iqcr-nss_wrapper-1.1.5/lib/libnss_wrapper.so.0.2.5
gzipping man pages under /nix/store/c40l7digycryw1xk4l325qbn3303iqcr-nss_wrapper-1.1.5/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c40l7digycryw1xk4l325qbn3303iqcr-nss_wrapper-1.1.5/lib  /nix/store/c40l7digycryw1xk4l325qbn3303iqcr-nss_wrapper-1.1.5/bin
patching script interpreter paths in /nix/store/c40l7digycryw1xk4l325qbn3303iqcr-nss_wrapper-1.1.5
checking for references to /build in /nix/store/c40l7digycryw1xk4l325qbn3303iqcr-nss_wrapper-1.1.5...
/nix/store/c40l7digycryw1xk4l325qbn3303iqcr-nss_wrapper-1.1.5
```

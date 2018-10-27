From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-junit-report: init at 2018-06-14 (385fac0ce9a)
Date: Sat, 27 Oct 2018 13:39:58 +0000
Message-ID: <48318.c433621128@nixpkgs.nixlore.dev>
In-Reply-To: <48318@nixpkgs.nixlore.dev>
References: <48318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48318#issuecomment-433621128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48318&attempt_id=0d3ab4d6-fde5-4375-abf8-2c7d3b1c0d55)

Attempted: go-junit-report

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l91v09dgdlydq87avvkmvlip62g33281-go-junit-report-unstable-2018-06-14-bin
shrinking /nix/store/l91v09dgdlydq87avvkmvlip62g33281-go-junit-report-unstable-2018-06-14-bin/bin/go-junit-report
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l91v09dgdlydq87avvkmvlip62g33281-go-junit-report-unstable-2018-06-14-bin/bin
patching script interpreter paths in /nix/store/l91v09dgdlydq87avvkmvlip62g33281-go-junit-report-unstable-2018-06-14-bin
checking for references to /build in /nix/store/l91v09dgdlydq87avvkmvlip62g33281-go-junit-report-unstable-2018-06-14-bin...
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/l91v09dgdlydq87avvkmvlip62g33281-go-junit-report-unstable-2018-06-14-bin
```

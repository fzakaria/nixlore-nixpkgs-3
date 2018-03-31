From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.11 -> 1.5.12
Date: Sat, 31 Mar 2018 10:10:40 +0000
Message-ID: <38200.c377682167@nixpkgs.nixlore.dev>
In-Reply-To: <38200@nixpkgs.nixlore.dev>
References: <38200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38200#issuecomment-377682167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38200&attempt_id=0ea1a305-f8cf-4d18-987f-df8fe5fd3eca)

Attempted: matio

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sjfaf9smpk844fv5d2zsjrj2bdccy62h-matio-1.5.12
shrinking /nix/store/sjfaf9smpk844fv5d2zsjrj2bdccy62h-matio-1.5.12/bin/matdump
shrinking /nix/store/sjfaf9smpk844fv5d2zsjrj2bdccy62h-matio-1.5.12/lib/libmatio.so.4.4.1
gzipping man pages under /nix/store/sjfaf9smpk844fv5d2zsjrj2bdccy62h-matio-1.5.12/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sjfaf9smpk844fv5d2zsjrj2bdccy62h-matio-1.5.12/lib  /nix/store/sjfaf9smpk844fv5d2zsjrj2bdccy62h-matio-1.5.12/bin
patching script interpreter paths in /nix/store/sjfaf9smpk844fv5d2zsjrj2bdccy62h-matio-1.5.12
checking for references to /build in /nix/store/sjfaf9smpk844fv5d2zsjrj2bdccy62h-matio-1.5.12...
/nix/store/sjfaf9smpk844fv5d2zsjrj2bdccy62h-matio-1.5.12
```

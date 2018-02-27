From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblogging: 1.0.5 -> 1.0.6
Date: Tue, 27 Feb 2018 05:44:02 +0000
Message-ID: <35781.c368754606@nixpkgs.nixlore.dev>
In-Reply-To: <35781@nixpkgs.nixlore.dev>
References: <35781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35781#issuecomment-368754606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35781&attempt_id=f95bf0c0-d70e-4e1c-b712-8b98aff6a783)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1bqr2w33qs8prr9pf72abnljivy1jc86-liblogging-1.0.6
shrinking /nix/store/1bqr2w33qs8prr9pf72abnljivy1jc86-liblogging-1.0.6/bin/stdlogctl
shrinking /nix/store/1bqr2w33qs8prr9pf72abnljivy1jc86-liblogging-1.0.6/lib/liblogging-rfc3195.so.0.0.0
shrinking /nix/store/1bqr2w33qs8prr9pf72abnljivy1jc86-liblogging-1.0.6/lib/liblogging-stdlog.so.0.1.0
gzipping man pages under /nix/store/1bqr2w33qs8prr9pf72abnljivy1jc86-liblogging-1.0.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1bqr2w33qs8prr9pf72abnljivy1jc86-liblogging-1.0.6/lib  /nix/store/1bqr2w33qs8prr9pf72abnljivy1jc86-liblogging-1.0.6/bin 
patching script interpreter paths in /nix/store/1bqr2w33qs8prr9pf72abnljivy1jc86-liblogging-1.0.6
checking for references to /tmp/nix-build-liblogging-1.0.6.drv-0 in /nix/store/1bqr2w33qs8prr9pf72abnljivy1jc86-liblogging-1.0.6...
```

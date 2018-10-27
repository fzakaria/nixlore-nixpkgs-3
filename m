From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.12 -> 1.5.13
Date: Sat, 27 Oct 2018 13:50:58 +0000
Message-ID: <49263.c433622059@nixpkgs.nixlore.dev>
In-Reply-To: <49263@nixpkgs.nixlore.dev>
References: <49263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49263#issuecomment-433622059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49263&attempt_id=ed9aec36-98ad-49a4-b626-0cca3c69e8ac)

Attempted: matio

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lvdyp9ql68ml50ys1ndwim2j0sxlbl8w-matio-1.5.13
shrinking /nix/store/lvdyp9ql68ml50ys1ndwim2j0sxlbl8w-matio-1.5.13/bin/matdump
shrinking /nix/store/lvdyp9ql68ml50ys1ndwim2j0sxlbl8w-matio-1.5.13/lib/libmatio.so.4.4.2
gzipping man pages under /nix/store/lvdyp9ql68ml50ys1ndwim2j0sxlbl8w-matio-1.5.13/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lvdyp9ql68ml50ys1ndwim2j0sxlbl8w-matio-1.5.13/lib  /nix/store/lvdyp9ql68ml50ys1ndwim2j0sxlbl8w-matio-1.5.13/bin
patching script interpreter paths in /nix/store/lvdyp9ql68ml50ys1ndwim2j0sxlbl8w-matio-1.5.13
checking for references to /build in /nix/store/lvdyp9ql68ml50ys1ndwim2j0sxlbl8w-matio-1.5.13...
/nix/store/lvdyp9ql68ml50ys1ndwim2j0sxlbl8w-matio-1.5.13
```

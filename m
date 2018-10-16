From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vbam: unstable-2017-09-04 -> 2.1.0
Date: Tue, 16 Oct 2018 14:46:19 +0000
Message-ID: <48566.c430266385@nixpkgs.nixlore.dev>
In-Reply-To: <48566@nixpkgs.nixlore.dev>
References: <48566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48566#issuecomment-430266385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48566&attempt_id=648f7519-4d0b-4e2c-9de0-7bbf8679250f)

Attempted: vbam

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/24smx8r377m5514yzxi4pnccnbw7i6sm-visualboyadvance-m-2.1.0
shrinking /nix/store/24smx8r377m5514yzxi4pnccnbw7i6sm-visualboyadvance-m-2.1.0/bin/vbam
gzipping man pages under /nix/store/24smx8r377m5514yzxi4pnccnbw7i6sm-visualboyadvance-m-2.1.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/24smx8r377m5514yzxi4pnccnbw7i6sm-visualboyadvance-m-2.1.0/bin
patching script interpreter paths in /nix/store/24smx8r377m5514yzxi4pnccnbw7i6sm-visualboyadvance-m-2.1.0
checking for references to /build in /nix/store/24smx8r377m5514yzxi4pnccnbw7i6sm-visualboyadvance-m-2.1.0...
/nix/store/24smx8r377m5514yzxi4pnccnbw7i6sm-visualboyadvance-m-2.1.0
```

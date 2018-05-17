From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.52 -> 0.9.54
Date: Thu, 17 May 2018 14:49:55 +0000
Message-ID: <40676.c389893918@nixpkgs.nixlore.dev>
In-Reply-To: <40676@nixpkgs.nixlore.dev>
References: <40676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40676#issuecomment-389893918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40676&attempt_id=7bcdc8ad-1139-46ca-ab66-51170b94c87a)

Attempted: firejail

Partial log (click to expand)
```
shrinking /nix/store/p7kjcryrydyngihcvcy4flxpf0ijpwii-firejail-0.9.54/lib/firejail/libtrace.so
shrinking /nix/store/p7kjcryrydyngihcvcy4flxpf0ijpwii-firejail-0.9.54/bin/firecfg
shrinking /nix/store/p7kjcryrydyngihcvcy4flxpf0ijpwii-firejail-0.9.54/bin/firemon
shrinking /nix/store/p7kjcryrydyngihcvcy4flxpf0ijpwii-firejail-0.9.54/bin/firejail
gzipping man pages under /nix/store/p7kjcryrydyngihcvcy4flxpf0ijpwii-firejail-0.9.54/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7kjcryrydyngihcvcy4flxpf0ijpwii-firejail-0.9.54/lib  /nix/store/p7kjcryrydyngihcvcy4flxpf0ijpwii-firejail-0.9.54/bin
patching script interpreter paths in /nix/store/p7kjcryrydyngihcvcy4flxpf0ijpwii-firejail-0.9.54
checking for references to /build in /nix/store/p7kjcryrydyngihcvcy4flxpf0ijpwii-firejail-0.9.54...
/nix/store/p7kjcryrydyngihcvcy4flxpf0ijpwii-firejail-0.9.54
```

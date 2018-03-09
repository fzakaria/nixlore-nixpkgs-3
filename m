From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.10 -> 1.5.11
Date: Fri, 09 Mar 2018 08:26:45 +0000
Message-ID: <36616.c371746021@nixpkgs.nixlore.dev>
In-Reply-To: <36616@nixpkgs.nixlore.dev>
References: <36616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36616#issuecomment-371746021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36616&attempt_id=d67c0217-fbfc-4f15-aa31-c58f68e4910c)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/252hdlnl6q9xajw71ydmpgi5nnybdc0n-matio-1.5.11
shrinking /nix/store/252hdlnl6q9xajw71ydmpgi5nnybdc0n-matio-1.5.11/bin/matdump
shrinking /nix/store/252hdlnl6q9xajw71ydmpgi5nnybdc0n-matio-1.5.11/lib/libmatio.so.4.4.0
gzipping man pages under /nix/store/252hdlnl6q9xajw71ydmpgi5nnybdc0n-matio-1.5.11/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/252hdlnl6q9xajw71ydmpgi5nnybdc0n-matio-1.5.11/lib  /nix/store/252hdlnl6q9xajw71ydmpgi5nnybdc0n-matio-1.5.11/bin 
patching script interpreter paths in /nix/store/252hdlnl6q9xajw71ydmpgi5nnybdc0n-matio-1.5.11
checking for references to /tmp/nix-build-matio-1.5.11.drv-0 in /nix/store/252hdlnl6q9xajw71ydmpgi5nnybdc0n-matio-1.5.11...
/nix/store/252hdlnl6q9xajw71ydmpgi5nnybdc0n-matio-1.5.11
```

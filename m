From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.11 -> 1.5.12
Date: Sat, 31 Mar 2018 10:09:55 +0000
Message-ID: <38200.c377682124@nixpkgs.nixlore.dev>
In-Reply-To: <38200@nixpkgs.nixlore.dev>
References: <38200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38200#issuecomment-377682124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38200&attempt_id=22c86e60-7597-4fb2-ac80-ef05a757ed46)

Attempted: matio

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g0zdli6b3hzmnwdzyq1jblh89kqvxaqw-matio-1.5.12
shrinking /nix/store/g0zdli6b3hzmnwdzyq1jblh89kqvxaqw-matio-1.5.12/lib/libmatio.so.4.4.1
shrinking /nix/store/g0zdli6b3hzmnwdzyq1jblh89kqvxaqw-matio-1.5.12/bin/matdump
gzipping man pages under /nix/store/g0zdli6b3hzmnwdzyq1jblh89kqvxaqw-matio-1.5.12/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g0zdli6b3hzmnwdzyq1jblh89kqvxaqw-matio-1.5.12/lib  /nix/store/g0zdli6b3hzmnwdzyq1jblh89kqvxaqw-matio-1.5.12/bin
patching script interpreter paths in /nix/store/g0zdli6b3hzmnwdzyq1jblh89kqvxaqw-matio-1.5.12
checking for references to /build in /nix/store/g0zdli6b3hzmnwdzyq1jblh89kqvxaqw-matio-1.5.12...
/nix/store/g0zdli6b3hzmnwdzyq1jblh89kqvxaqw-matio-1.5.12
```

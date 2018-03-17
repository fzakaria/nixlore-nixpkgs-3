From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imapfilter: 2.6.10 -> 2.6.11
Date: Sat, 17 Mar 2018 01:01:09 +0000
Message-ID: <37202.c373881761@nixpkgs.nixlore.dev>
In-Reply-To: <37202@nixpkgs.nixlore.dev>
References: <37202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37202#issuecomment-373881761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37202&attempt_id=bca65aab-4875-45dc-a9ee-afd7ea211a9d)

Attempted: imapfilter

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/3r0hyd5qi57xscf8h55cs4n403c55kxi-imapfilter-2.6.11/man to /nix/store/3r0hyd5qi57xscf8h55cs4n403c55kxi-imapfilter-2.6.11/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/3r0hyd5qi57xscf8h55cs4n403c55kxi-imapfilter-2.6.11
shrinking /nix/store/3r0hyd5qi57xscf8h55cs4n403c55kxi-imapfilter-2.6.11/bin/imapfilter
gzipping man pages under /nix/store/3r0hyd5qi57xscf8h55cs4n403c55kxi-imapfilter-2.6.11/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3r0hyd5qi57xscf8h55cs4n403c55kxi-imapfilter-2.6.11/bin
patching script interpreter paths in /nix/store/3r0hyd5qi57xscf8h55cs4n403c55kxi-imapfilter-2.6.11
checking for references to /build in /nix/store/3r0hyd5qi57xscf8h55cs4n403c55kxi-imapfilter-2.6.11...
/nix/store/3r0hyd5qi57xscf8h55cs4n403c55kxi-imapfilter-2.6.11
```

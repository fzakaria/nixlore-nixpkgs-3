From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: fix a missed syscall in seccomp
Date: Mon, 11 Jun 2018 11:03:42 +0000
Message-ID: <41831.c396205611@nixpkgs.nixlore.dev>
In-Reply-To: <41831@nixpkgs.nixlore.dev>
References: <41831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41831#issuecomment-396205611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41831&attempt_id=f438f8cd-9be4-4d12-98f5-8fc89f7f042c)

Attempted: ntp

Partial log (click to expand)
```
shrinking /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11/bin/ntpq
shrinking /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11/bin/ntp-keygen
shrinking /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11/bin/ntptime
shrinking /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11/bin/tickadj
gzipping man pages under /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11/libexec  /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11/bin  /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11/sbin
patching script interpreter paths in /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11
checking for references to /build in /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11...
moving /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11/sbin/* to /nix/store/d4j8jg29rha73mfpc9a30jark64mr2bz-ntp-4.2.8p11/bin
```

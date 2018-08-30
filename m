From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg22: 2.2.9 -> 2.2.10
Date: Thu, 30 Aug 2018 23:39:15 +0000
Message-ID: <45809.c417502148@nixpkgs.nixlore.dev>
In-Reply-To: <45809@nixpkgs.nixlore.dev>
References: <45809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45809#issuecomment-417502148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45809&attempt_id=10c7cdc4-9988-4987-950e-9940e163a483)

Attempted: gnupg22

Partial log (click to expand)
```
shrinking /nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10/bin/kbxutil
gzipping man pages under /nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10/lib  /nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10/libexec  /nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10/bin  /nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10/sbin
patching script interpreter paths in /nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10
/nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10...
moving /nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10/sbin/* to /nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10/bin
/nix/store/39ajw2rjxh1lgzz6nqz5sjfam5rlx46j-gnupg-2.2.10
```

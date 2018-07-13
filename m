From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.8 -> 2.2.9
Date: Fri, 13 Jul 2018 01:11:30 +0000
Message-ID: <43431.c404695902@nixpkgs.nixlore.dev>
In-Reply-To: <43431@nixpkgs.nixlore.dev>
References: <43431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43431#issuecomment-404695902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43431&attempt_id=69b53a53-53cb-4e3a-9d40-b8a215d75fcc)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9/bin/kbxutil
gzipping man pages under /nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9/lib  /nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9/libexec  /nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9/bin  /nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9/sbin
patching script interpreter paths in /nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9
/nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
/nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9...
moving /nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9/sbin/* to /nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9/bin
/nix/store/98r5qgqdy4kpgjnlpdfs509sy41yai5b-gnupg-2.2.9
```

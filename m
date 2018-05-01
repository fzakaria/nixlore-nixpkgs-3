From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 15:09:10 +0000
Message-ID: <39790.c385694867@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385694867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=286e54a1-a303-4f75-96ba-a08590c0b406)

Attempted: mailutils

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-mailutils-3.4.drv-0/mailutils-3.4/mimeview'
post-installation fixup
gzipping man pages under /nix/store/vm0v2aic1aysi93lairhzsydvg3w4qcq-mailutils-3.4/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vm0v2aic1aysi93lairhzsydvg3w4qcq-mailutils-3.4/lib  /nix/store/vm0v2aic1aysi93lairhzsydvg3w4qcq-mailutils-3.4/libexec  /nix/store/vm0v2aic1aysi93lairhzsydvg3w4qcq-mailutils-3.4/bin  /nix/store/vm0v2aic1aysi93lairhzsydvg3w4qcq-mailutils-3.4/sbin
patching script interpreter paths in /nix/store/vm0v2aic1aysi93lairhzsydvg3w4qcq-mailutils-3.4
/nix/store/vm0v2aic1aysi93lairhzsydvg3w4qcq-mailutils-3.4/bin/guimb: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/vm0v2aic1aysi93lairhzsydvg3w4qcq-mailutils-3.4/bin/mailutils-config: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
moving /nix/store/vm0v2aic1aysi93lairhzsydvg3w4qcq-mailutils-3.4/sbin/* to /nix/store/vm0v2aic1aysi93lairhzsydvg3w4qcq-mailutils-3.4/bin
/nix/store/vm0v2aic1aysi93lairhzsydvg3w4qcq-mailutils-3.4
```

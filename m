From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerstat: 0.02.16 -> 0.02.17
Date: Wed, 06 Jun 2018 05:40:57 +0000
Message-ID: <41531.c394946533@nixpkgs.nixlore.dev>
In-Reply-To: <41531@nixpkgs.nixlore.dev>
References: <41531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41531#issuecomment-394946533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41531&attempt_id=4a6a4efb-202e-44ac-90be-c5d24c4d3ac5)

Attempted: powerstat

Partial log (click to expand)
```
cp powerstat.8.gz /nix/store/1q7hifi7jvv22y20h3rgp268k1p52cph-powerstat-0.02.17/usr/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1q7hifi7jvv22y20h3rgp268k1p52cph-powerstat-0.02.17
shrinking /nix/store/1q7hifi7jvv22y20h3rgp268k1p52cph-powerstat-0.02.17/bin/powerstat
gzipping man pages under /nix/store/1q7hifi7jvv22y20h3rgp268k1p52cph-powerstat-0.02.17/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1q7hifi7jvv22y20h3rgp268k1p52cph-powerstat-0.02.17/bin
patching script interpreter paths in /nix/store/1q7hifi7jvv22y20h3rgp268k1p52cph-powerstat-0.02.17
checking for references to /build in /nix/store/1q7hifi7jvv22y20h3rgp268k1p52cph-powerstat-0.02.17...
/nix/store/1q7hifi7jvv22y20h3rgp268k1p52cph-powerstat-0.02.17
```

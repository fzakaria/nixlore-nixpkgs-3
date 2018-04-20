From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180325 -> 20180412
Date: Fri, 20 Apr 2018 18:28:51 +0000
Message-ID: <39271.c383183285@nixpkgs.nixlore.dev>
In-Reply-To: <39271@nixpkgs.nixlore.dev>
References: <39271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39271#issuecomment-383183285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39271&attempt_id=830e9752-7778-4787-9c35-8bc9804e539f)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mbzbq2scxln3agcg59sazb86jba1p0lf-chirp-daily-20180412
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mbzbq2scxln3agcg59sazb86jba1p0lf-chirp-daily-20180412/bin
patching script interpreter paths in /nix/store/mbzbq2scxln3agcg59sazb86jba1p0lf-chirp-daily-20180412
/nix/store/mbzbq2scxln3agcg59sazb86jba1p0lf-chirp-daily-20180412/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python"
/nix/store/mbzbq2scxln3agcg59sazb86jba1p0lf-chirp-daily-20180412/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python"
checking for references to /build in /nix/store/mbzbq2scxln3agcg59sazb86jba1p0lf-chirp-daily-20180412...
/nix/store/mbzbq2scxln3agcg59sazb86jba1p0lf-chirp-daily-20180412
```

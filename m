From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl updated, tested on nixos x86_64
Date: Sat, 20 Oct 2018 23:55:54 +0000
Message-ID: <48763.c431627137@nixpkgs.nixlore.dev>
In-Reply-To: <48763@nixpkgs.nixlore.dev>
References: <48763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48763#issuecomment-431627137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48763&attempt_id=8c7eeb77-b114-410f-8159-994fa3333c1f)

Attempted: maxima

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fx4vay2jrqbs8krnqr03d1cgwfrjcxmn-maxima-5.41.0
gzipping man pages under /nix/store/fx4vay2jrqbs8krnqr03d1cgwfrjcxmn-maxima-5.41.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fx4vay2jrqbs8krnqr03d1cgwfrjcxmn-maxima-5.41.0/lib  /nix/store/fx4vay2jrqbs8krnqr03d1cgwfrjcxmn-maxima-5.41.0/libexec  /nix/store/fx4vay2jrqbs8krnqr03d1cgwfrjcxmn-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/fx4vay2jrqbs8krnqr03d1cgwfrjcxmn-maxima-5.41.0
/nix/store/fx4vay2jrqbs8krnqr03d1cgwfrjcxmn-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/fx4vay2jrqbs8krnqr03d1cgwfrjcxmn-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/fx4vay2jrqbs8krnqr03d1cgwfrjcxmn-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/fx4vay2jrqbs8krnqr03d1cgwfrjcxmn-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fx4vay2jrqbs8krnqr03d1cgwfrjcxmn-maxima-5.41.0...
```

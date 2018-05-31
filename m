From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftwLongDouble: 3.3.7 -> 3.3.8
Date: Thu, 31 May 2018 03:58:12 +0000
Message-ID: <41299.c393394163@nixpkgs.nixlore.dev>
In-Reply-To: <41299@nixpkgs.nixlore.dev>
References: <41299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41299#issuecomment-393394163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41299&attempt_id=dae194bf-d902-4293-a6b1-2ffea3f40995)

Attempted: fftwLongDouble

Partial log (click to expand)
```
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mwi2i28l75kmmcxidxi1dkp6nb6nnccm-fftw-long-double-3.3.8/lib
patching script interpreter paths in /nix/store/mwi2i28l75kmmcxidxi1dkp6nb6nnccm-fftw-long-double-3.3.8
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/371w0fb59y7hkzzlh6gpqmlcrdd44w25-fftw-long-double-3.3.8-dev/lib  /nix/store/371w0fb59y7hkzzlh6gpqmlcrdd44w25-fftw-long-double-3.3.8-dev/bin
patching script interpreter paths in /nix/store/371w0fb59y7hkzzlh6gpqmlcrdd44w25-fftw-long-double-3.3.8-dev
/nix/store/371w0fb59y7hkzzlh6gpqmlcrdd44w25-fftw-long-double-3.3.8-dev/bin/fftw-wisdom-to-conf: interpreter directive changed from " /bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
gzipping man pages under /nix/store/68h9qfp9cvy49dzakg2qbw5zqgxb78v8-fftw-long-double-3.3.8-man/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/68h9qfp9cvy49dzakg2qbw5zqgxb78v8-fftw-long-double-3.3.8-man
```

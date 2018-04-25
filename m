From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fio: 3.5 -> 3.6, enable on darwin
Date: Wed, 25 Apr 2018 07:26:14 +0000
Message-ID: <39452.c384186760@nixpkgs.nixlore.dev>
In-Reply-To: <39452@nixpkgs.nixlore.dev>
References: <39452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39452#issuecomment-384186760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39452&attempt_id=26551bef-5c00-431d-aa39-8776d6ec3af9)

Attempted: fio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7lrhayznq84kd5xp6rwzjx2xlshkazg7-fio-3.6/bin
patching script interpreter paths in /nix/store/7lrhayznq84kd5xp6rwzjx2xlshkazg7-fio-3.6
/nix/store/7lrhayznq84kd5xp6rwzjx2xlshkazg7-fio-3.6/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python2.7"
/nix/store/7lrhayznq84kd5xp6rwzjx2xlshkazg7-fio-3.6/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python2.7"
/nix/store/7lrhayznq84kd5xp6rwzjx2xlshkazg7-fio-3.6/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python2.7"
/nix/store/7lrhayznq84kd5xp6rwzjx2xlshkazg7-fio-3.6/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/7lrhayznq84kd5xp6rwzjx2xlshkazg7-fio-3.6/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python2.7"
/nix/store/7lrhayznq84kd5xp6rwzjx2xlshkazg7-fio-3.6/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/7lrhayznq84kd5xp6rwzjx2xlshkazg7-fio-3.6...
/nix/store/7lrhayznq84kd5xp6rwzjx2xlshkazg7-fio-3.6
```

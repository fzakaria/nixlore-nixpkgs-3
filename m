From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.5 -> 3.6
Date: Fri, 20 Apr 2018 13:14:29 +0000
Message-ID: <39242.c383091930@nixpkgs.nixlore.dev>
In-Reply-To: <39242@nixpkgs.nixlore.dev>
References: <39242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39242#issuecomment-383091930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39242&attempt_id=c791f0c4-71c6-48d1-82fd-475bb4e4d1df)

Attempted: fio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/bxykxm14c6gd26q1nknr0s4gkssnw39x-fio-3.6/bin
patching script interpreter paths in /nix/store/bxykxm14c6gd26q1nknr0s4gkssnw39x-fio-3.6
/nix/store/bxykxm14c6gd26q1nknr0s4gkssnw39x-fio-3.6/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python2.7"
/nix/store/bxykxm14c6gd26q1nknr0s4gkssnw39x-fio-3.6/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python2.7"
/nix/store/bxykxm14c6gd26q1nknr0s4gkssnw39x-fio-3.6/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python2.7"
/nix/store/bxykxm14c6gd26q1nknr0s4gkssnw39x-fio-3.6/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/bxykxm14c6gd26q1nknr0s4gkssnw39x-fio-3.6/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python2.7"
/nix/store/bxykxm14c6gd26q1nknr0s4gkssnw39x-fio-3.6/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/bxykxm14c6gd26q1nknr0s4gkssnw39x-fio-3.6...
/nix/store/bxykxm14c6gd26q1nknr0s4gkssnw39x-fio-3.6
```

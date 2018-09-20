From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.8 -> 3.10
Date: Thu, 20 Sep 2018 21:12:05 +0000
Message-ID: <47058.c423334917@nixpkgs.nixlore.dev>
In-Reply-To: <47058@nixpkgs.nixlore.dev>
References: <47058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47058#issuecomment-423334917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47058&attempt_id=a0b2ae84-e66c-4dc8-9ded-659298eeca8a)

Attempted: fio

Partial log (click to expand)
```
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jqp7h8fja4m9agihrdbj4rgdvxihrlxm-fio-3.10/bin
patching script interpreter paths in /nix/store/jqp7h8fja4m9agihrdbj4rgdvxihrlxm-fio-3.10
/nix/store/jqp7h8fja4m9agihrdbj4rgdvxihrlxm-fio-3.10/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python2.7"
/nix/store/jqp7h8fja4m9agihrdbj4rgdvxihrlxm-fio-3.10/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/jqp7h8fja4m9agihrdbj4rgdvxihrlxm-fio-3.10/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python2.7"
/nix/store/jqp7h8fja4m9agihrdbj4rgdvxihrlxm-fio-3.10/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python2.7"
/nix/store/jqp7h8fja4m9agihrdbj4rgdvxihrlxm-fio-3.10/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python2.7"
/nix/store/jqp7h8fja4m9agihrdbj4rgdvxihrlxm-fio-3.10/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/jqp7h8fja4m9agihrdbj4rgdvxihrlxm-fio-3.10
```

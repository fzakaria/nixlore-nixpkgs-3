From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fio: 3.5 -> 3.6, enable on darwin
Date: Wed, 25 Apr 2018 04:44:18 +0000
Message-ID: <39452.c384159188@nixpkgs.nixlore.dev>
In-Reply-To: <39452@nixpkgs.nixlore.dev>
References: <39452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39452#issuecomment-384159188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39452&attempt_id=6cde4afa-3b94-4d6c-a665-594b8237f973)

Attempted: fio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/lp8vr5bx92afya7brdfw4daxgixnjd04-fio-3.6/bin
patching script interpreter paths in /nix/store/lp8vr5bx92afya7brdfw4daxgixnjd04-fio-3.6
/nix/store/lp8vr5bx92afya7brdfw4daxgixnjd04-fio-3.6/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/lp8vr5bx92afya7brdfw4daxgixnjd04-fio-3.6/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2.7"
/nix/store/lp8vr5bx92afya7brdfw4daxgixnjd04-fio-3.6/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/lp8vr5bx92afya7brdfw4daxgixnjd04-fio-3.6/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2.7"
/nix/store/lp8vr5bx92afya7brdfw4daxgixnjd04-fio-3.6/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2.7"
/nix/store/lp8vr5bx92afya7brdfw4daxgixnjd04-fio-3.6/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2.7"
checking for references to /build in /nix/store/lp8vr5bx92afya7brdfw4daxgixnjd04-fio-3.6...
/nix/store/lp8vr5bx92afya7brdfw4daxgixnjd04-fio-3.6
```

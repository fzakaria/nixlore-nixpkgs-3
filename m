From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.11 -> 3.12
Date: Sat, 10 Nov 2018 04:36:00 +0000
Message-ID: <50122.c437557658@nixpkgs.nixlore.dev>
In-Reply-To: <50122@nixpkgs.nixlore.dev>
References: <50122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50122#issuecomment-437557658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50122&attempt_id=35137b77-a1a3-4b52-a31e-21a95f474d14)

Attempted: fio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/l2z6kv4r0hlkxb8cnh90mi9p3k1clr17-fio-3.12/bin
patching script interpreter paths in /nix/store/l2z6kv4r0hlkxb8cnh90mi9p3k1clr17-fio-3.12
/nix/store/l2z6kv4r0hlkxb8cnh90mi9p3k1clr17-fio-3.12/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python2.7"
/nix/store/l2z6kv4r0hlkxb8cnh90mi9p3k1clr17-fio-3.12/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python2.7"
/nix/store/l2z6kv4r0hlkxb8cnh90mi9p3k1clr17-fio-3.12/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python2.7"
/nix/store/l2z6kv4r0hlkxb8cnh90mi9p3k1clr17-fio-3.12/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/l2z6kv4r0hlkxb8cnh90mi9p3k1clr17-fio-3.12/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python2.7"
/nix/store/l2z6kv4r0hlkxb8cnh90mi9p3k1clr17-fio-3.12/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/l2z6kv4r0hlkxb8cnh90mi9p3k1clr17-fio-3.12...
/nix/store/l2z6kv4r0hlkxb8cnh90mi9p3k1clr17-fio-3.12
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.11 -> 3.12
Date: Sat, 10 Nov 2018 04:36:08 +0000
Message-ID: <50122.c437557665@nixpkgs.nixlore.dev>
In-Reply-To: <50122@nixpkgs.nixlore.dev>
References: <50122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50122#issuecomment-437557665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50122&attempt_id=491bd421-f99e-4012-b78a-a7ea4594bdc9)

Attempted: fio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/r07h1986lnjx7a3ib0i2zija1kk8mgv3-fio-3.12/bin
patching script interpreter paths in /nix/store/r07h1986lnjx7a3ib0i2zija1kk8mgv3-fio-3.12
/nix/store/r07h1986lnjx7a3ib0i2zija1kk8mgv3-fio-3.12/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2.7"
/nix/store/r07h1986lnjx7a3ib0i2zija1kk8mgv3-fio-3.12/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/r07h1986lnjx7a3ib0i2zija1kk8mgv3-fio-3.12/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2.7"
/nix/store/r07h1986lnjx7a3ib0i2zija1kk8mgv3-fio-3.12/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2.7"
/nix/store/r07h1986lnjx7a3ib0i2zija1kk8mgv3-fio-3.12/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/r07h1986lnjx7a3ib0i2zija1kk8mgv3-fio-3.12/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/r07h1986lnjx7a3ib0i2zija1kk8mgv3-fio-3.12...
/nix/store/r07h1986lnjx7a3ib0i2zija1kk8mgv3-fio-3.12
```

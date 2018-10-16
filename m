From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.10 -> 3.11
Date: Tue, 16 Oct 2018 05:47:08 +0000
Message-ID: <48516.c430108876@nixpkgs.nixlore.dev>
In-Reply-To: <48516@nixpkgs.nixlore.dev>
References: <48516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48516#issuecomment-430108876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48516&attempt_id=8d020a3e-049f-4cdc-959a-4a5f6687640c)

Attempted: fio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ra2ljj6pm1ikl23gb6vcr757qrshjr5g-fio-3.11/bin
patching script interpreter paths in /nix/store/ra2ljj6pm1ikl23gb6vcr757qrshjr5g-fio-3.11
/nix/store/ra2ljj6pm1ikl23gb6vcr757qrshjr5g-fio-3.11/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python2.7"
/nix/store/ra2ljj6pm1ikl23gb6vcr757qrshjr5g-fio-3.11/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ra2ljj6pm1ikl23gb6vcr757qrshjr5g-fio-3.11/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python2.7"
/nix/store/ra2ljj6pm1ikl23gb6vcr757qrshjr5g-fio-3.11/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python2.7"
/nix/store/ra2ljj6pm1ikl23gb6vcr757qrshjr5g-fio-3.11/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/ra2ljj6pm1ikl23gb6vcr757qrshjr5g-fio-3.11/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/ra2ljj6pm1ikl23gb6vcr757qrshjr5g-fio-3.11...
/nix/store/ra2ljj6pm1ikl23gb6vcr757qrshjr5g-fio-3.11
```

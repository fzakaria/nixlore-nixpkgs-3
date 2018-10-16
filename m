From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.10 -> 3.11
Date: Tue, 16 Oct 2018 05:47:07 +0000
Message-ID: <48516.c430108875@nixpkgs.nixlore.dev>
In-Reply-To: <48516@nixpkgs.nixlore.dev>
References: <48516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48516#issuecomment-430108875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48516&attempt_id=28e986df-0931-4b7e-bc81-36ea3463911d)

Attempted: fio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/lhvqsr9q2jj2lljzx43dc93yp87lg4ic-fio-3.11/bin
patching script interpreter paths in /nix/store/lhvqsr9q2jj2lljzx43dc93yp87lg4ic-fio-3.11
/nix/store/lhvqsr9q2jj2lljzx43dc93yp87lg4ic-fio-3.11/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python2.7"
/nix/store/lhvqsr9q2jj2lljzx43dc93yp87lg4ic-fio-3.11/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python2.7"
/nix/store/lhvqsr9q2jj2lljzx43dc93yp87lg4ic-fio-3.11/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python2.7"
/nix/store/lhvqsr9q2jj2lljzx43dc93yp87lg4ic-fio-3.11/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/lhvqsr9q2jj2lljzx43dc93yp87lg4ic-fio-3.11/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python2.7"
/nix/store/lhvqsr9q2jj2lljzx43dc93yp87lg4ic-fio-3.11/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lhvqsr9q2jj2lljzx43dc93yp87lg4ic-fio-3.11...
/nix/store/lhvqsr9q2jj2lljzx43dc93yp87lg4ic-fio-3.11
```

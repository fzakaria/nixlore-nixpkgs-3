From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.11 -> 3.12
Date: Sat, 10 Nov 2018 04:36:09 +0000
Message-ID: <50122.c437557667@nixpkgs.nixlore.dev>
In-Reply-To: <50122@nixpkgs.nixlore.dev>
References: <50122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50122#issuecomment-437557667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50122&attempt_id=c76c866f-9f15-4af8-8f55-48a80f0abc45)

Attempted: fio

Partial log (click to expand)
```
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/30p8c7gjhvvw80xv6ygnfrsxgpb67xzl-fio-3.12/bin
patching script interpreter paths in /nix/store/30p8c7gjhvvw80xv6ygnfrsxgpb67xzl-fio-3.12
/nix/store/30p8c7gjhvvw80xv6ygnfrsxgpb67xzl-fio-3.12/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python2.7"
/nix/store/30p8c7gjhvvw80xv6ygnfrsxgpb67xzl-fio-3.12/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/30p8c7gjhvvw80xv6ygnfrsxgpb67xzl-fio-3.12/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python2.7"
/nix/store/30p8c7gjhvvw80xv6ygnfrsxgpb67xzl-fio-3.12/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python2.7"
/nix/store/30p8c7gjhvvw80xv6ygnfrsxgpb67xzl-fio-3.12/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python2.7"
/nix/store/30p8c7gjhvvw80xv6ygnfrsxgpb67xzl-fio-3.12/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/30p8c7gjhvvw80xv6ygnfrsxgpb67xzl-fio-3.12
```

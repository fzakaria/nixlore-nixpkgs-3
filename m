From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.6 -> 3.7
Date: Wed, 06 Jun 2018 11:47:42 +0000
Message-ID: <41564.c395040729@nixpkgs.nixlore.dev>
In-Reply-To: <41564@nixpkgs.nixlore.dev>
References: <41564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41564#issuecomment-395040729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41564&attempt_id=5f66ad62-f9a7-4e36-93bc-acf9dba6f2b5)

Attempted: fio

Partial log (click to expand)
```
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c04005xbmrgixi7f2vzclhr0d25r1gk0-fio-3.7/bin
patching script interpreter paths in /nix/store/c04005xbmrgixi7f2vzclhr0d25r1gk0-fio-3.7
/nix/store/c04005xbmrgixi7f2vzclhr0d25r1gk0-fio-3.7/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/yac2j5l15gh3ph0wghpdf7gb7fir4s41-python-2.7.15/bin/python2.7"
/nix/store/c04005xbmrgixi7f2vzclhr0d25r1gk0-fio-3.7/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/c04005xbmrgixi7f2vzclhr0d25r1gk0-fio-3.7/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/yac2j5l15gh3ph0wghpdf7gb7fir4s41-python-2.7.15/bin/python2.7"
/nix/store/c04005xbmrgixi7f2vzclhr0d25r1gk0-fio-3.7/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/c04005xbmrgixi7f2vzclhr0d25r1gk0-fio-3.7/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/yac2j5l15gh3ph0wghpdf7gb7fir4s41-python-2.7.15/bin/python2.7"
/nix/store/c04005xbmrgixi7f2vzclhr0d25r1gk0-fio-3.7/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/yac2j5l15gh3ph0wghpdf7gb7fir4s41-python-2.7.15/bin/python2.7"
/nix/store/c04005xbmrgixi7f2vzclhr0d25r1gk0-fio-3.7
```

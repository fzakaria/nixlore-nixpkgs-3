From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fio: 3.5 -> 3.6, enable on darwin
Date: Wed, 25 Apr 2018 04:45:06 +0000
Message-ID: <39452.c384159287@nixpkgs.nixlore.dev>
In-Reply-To: <39452@nixpkgs.nixlore.dev>
References: <39452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39452#issuecomment-384159287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39452&attempt_id=f452f41e-c4f4-4ddb-9f19-d5eca06475c9)

Attempted: fio

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6r43cvjasksj287rmwya1hczb2qgl219-fio-3.6/bin
patching script interpreter paths in /nix/store/6r43cvjasksj287rmwya1hczb2qgl219-fio-3.6
/nix/store/6r43cvjasksj287rmwya1hczb2qgl219-fio-3.6/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/10f4qxb00wk9j6cicd9h1qzwqgnc36ji-python-2.7.14/bin/python2.7"
/nix/store/6r43cvjasksj287rmwya1hczb2qgl219-fio-3.6/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/6r43cvjasksj287rmwya1hczb2qgl219-fio-3.6/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/10f4qxb00wk9j6cicd9h1qzwqgnc36ji-python-2.7.14/bin/python2.7"
/nix/store/6r43cvjasksj287rmwya1hczb2qgl219-fio-3.6/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/10f4qxb00wk9j6cicd9h1qzwqgnc36ji-python-2.7.14/bin/python2.7"
/nix/store/6r43cvjasksj287rmwya1hczb2qgl219-fio-3.6/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/10f4qxb00wk9j6cicd9h1qzwqgnc36ji-python-2.7.14/bin/python2.7"
/nix/store/6r43cvjasksj287rmwya1hczb2qgl219-fio-3.6/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/6r43cvjasksj287rmwya1hczb2qgl219-fio-3.6
```

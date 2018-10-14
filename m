From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: init at 1.9.0
Date: Sun, 14 Oct 2018 09:27:50 +0000
Message-ID: <44028.c429609739@nixpkgs.nixlore.dev>
In-Reply-To: <44028@nixpkgs.nixlore.dev>
References: <44028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44028#issuecomment-429609739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44028&attempt_id=65280a41-5d98-4686-99e3-4114cbf30ca2)

Attempted: airflow

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w4xqg3wivkvwfvi61q4brd9kr5wd8xcf-python2.7-python2.7-apache-airflow-1.9.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w4xqg3wivkvwfvi61q4brd9kr5wd8xcf-python2.7-python2.7-apache-airflow-1.9.0/lib  /nix/store/w4xqg3wivkvwfvi61q4brd9kr5wd8xcf-python2.7-python2.7-apache-airflow-1.9.0/bin
patching script interpreter paths in /nix/store/w4xqg3wivkvwfvi61q4brd9kr5wd8xcf-python2.7-python2.7-apache-airflow-1.9.0
/nix/store/w4xqg3wivkvwfvi61q4brd9kr5wd8xcf-python2.7-python2.7-apache-airflow-1.9.0/lib/python2.7/site-packages/airflow/bin/airflow: interpreter directive changed from "/usr/bin/env python" to "/nix/store/zsrsxd6mi3i2axy9a4w2cl643rardimz-python-2.7.15/bin/python"
checking for references to /build in /nix/store/w4xqg3wivkvwfvi61q4brd9kr5wd8xcf-python2.7-python2.7-apache-airflow-1.9.0...
wrapping `/nix/store/w4xqg3wivkvwfvi61q4brd9kr5wd8xcf-python2.7-python2.7-apache-airflow-1.9.0/bin/airflow'...
wrapping `/nix/store/w4xqg3wivkvwfvi61q4brd9kr5wd8xcf-python2.7-python2.7-apache-airflow-1.9.0/bin/.airflow-wrapped'...
/nix/store/w4xqg3wivkvwfvi61q4brd9kr5wd8xcf-python2.7-python2.7-apache-airflow-1.9.0
```

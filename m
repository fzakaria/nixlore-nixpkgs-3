From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.6 -> 3.7
Date: Wed, 06 Jun 2018 11:47:48 +0000
Message-ID: <41564.c395040755@nixpkgs.nixlore.dev>
In-Reply-To: <41564@nixpkgs.nixlore.dev>
References: <41564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41564#issuecomment-395040755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41564&attempt_id=66a240b0-ab6f-467d-a388-9e61f615a32e)

Attempted: fio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ymxxla3rjs9pvhyj3jfrigswh45db8pc-fio-3.7/bin
patching script interpreter paths in /nix/store/ymxxla3rjs9pvhyj3jfrigswh45db8pc-fio-3.7
/nix/store/ymxxla3rjs9pvhyj3jfrigswh45db8pc-fio-3.7/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python2.7"
/nix/store/ymxxla3rjs9pvhyj3jfrigswh45db8pc-fio-3.7/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python2.7"
/nix/store/ymxxla3rjs9pvhyj3jfrigswh45db8pc-fio-3.7/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python2.7"
/nix/store/ymxxla3rjs9pvhyj3jfrigswh45db8pc-fio-3.7/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/ymxxla3rjs9pvhyj3jfrigswh45db8pc-fio-3.7/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python2.7"
/nix/store/ymxxla3rjs9pvhyj3jfrigswh45db8pc-fio-3.7/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ymxxla3rjs9pvhyj3jfrigswh45db8pc-fio-3.7...
/nix/store/ymxxla3rjs9pvhyj3jfrigswh45db8pc-fio-3.7
```

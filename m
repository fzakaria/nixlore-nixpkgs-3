From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.10 -> 3.11
Date: Tue, 16 Oct 2018 05:47:15 +0000
Message-ID: <48516.c430108898@nixpkgs.nixlore.dev>
In-Reply-To: <48516@nixpkgs.nixlore.dev>
References: <48516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48516#issuecomment-430108898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48516&attempt_id=15ef1213-4481-486f-a396-43f1ed35f000)

Attempted: fio

Partial log (click to expand)
```
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v7cjph4irsdkp4rkdihali1n52ffrpbs-fio-3.11/bin
patching script interpreter paths in /nix/store/v7cjph4irsdkp4rkdihali1n52ffrpbs-fio-3.11
/nix/store/v7cjph4irsdkp4rkdihali1n52ffrpbs-fio-3.11/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/7fhv83zdn3vqxhxhy4yk4y561jvh1rhq-python-2.7.15/bin/python2.7"
/nix/store/v7cjph4irsdkp4rkdihali1n52ffrpbs-fio-3.11/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/v7cjph4irsdkp4rkdihali1n52ffrpbs-fio-3.11/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/7fhv83zdn3vqxhxhy4yk4y561jvh1rhq-python-2.7.15/bin/python2.7"
/nix/store/v7cjph4irsdkp4rkdihali1n52ffrpbs-fio-3.11/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/7fhv83zdn3vqxhxhy4yk4y561jvh1rhq-python-2.7.15/bin/python2.7"
/nix/store/v7cjph4irsdkp4rkdihali1n52ffrpbs-fio-3.11/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/7fhv83zdn3vqxhxhy4yk4y561jvh1rhq-python-2.7.15/bin/python2.7"
/nix/store/v7cjph4irsdkp4rkdihali1n52ffrpbs-fio-3.11/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/bash"
/nix/store/v7cjph4irsdkp4rkdihali1n52ffrpbs-fio-3.11
```

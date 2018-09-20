From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.8 -> 3.10
Date: Thu, 20 Sep 2018 21:12:43 +0000
Message-ID: <47058.c423335094@nixpkgs.nixlore.dev>
In-Reply-To: <47058@nixpkgs.nixlore.dev>
References: <47058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47058#issuecomment-423335094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47058&attempt_id=b01b2c43-c99c-47ed-8f23-5ef2ed8218d7)

Attempted: fio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/x5dkfnwnz05cx0cr0bkkkh1lzl8ns1cx-fio-3.10/bin
patching script interpreter paths in /nix/store/x5dkfnwnz05cx0cr0bkkkh1lzl8ns1cx-fio-3.10
/nix/store/x5dkfnwnz05cx0cr0bkkkh1lzl8ns1cx-fio-3.10/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python2.7"
/nix/store/x5dkfnwnz05cx0cr0bkkkh1lzl8ns1cx-fio-3.10/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python2.7"
/nix/store/x5dkfnwnz05cx0cr0bkkkh1lzl8ns1cx-fio-3.10/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python2.7"
/nix/store/x5dkfnwnz05cx0cr0bkkkh1lzl8ns1cx-fio-3.10/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/x5dkfnwnz05cx0cr0bkkkh1lzl8ns1cx-fio-3.10/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python2.7"
/nix/store/x5dkfnwnz05cx0cr0bkkkh1lzl8ns1cx-fio-3.10/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/x5dkfnwnz05cx0cr0bkkkh1lzl8ns1cx-fio-3.10...
/nix/store/x5dkfnwnz05cx0cr0bkkkh1lzl8ns1cx-fio-3.10
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.8 -> 3.10
Date: Thu, 20 Sep 2018 21:13:13 +0000
Message-ID: <47058.c423335243@nixpkgs.nixlore.dev>
In-Reply-To: <47058@nixpkgs.nixlore.dev>
References: <47058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47058#issuecomment-423335243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47058&attempt_id=b32475bc-a32a-4adb-aa5a-cbd6c820f341)

Attempted: fio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/p5iml80sw2ldi5xmq1n6hb2qi1yf1f0q-fio-3.10/bin
patching script interpreter paths in /nix/store/p5iml80sw2ldi5xmq1n6hb2qi1yf1f0q-fio-3.10
/nix/store/p5iml80sw2ldi5xmq1n6hb2qi1yf1f0q-fio-3.10/bin/fio2gnuplot: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python2.7"
/nix/store/p5iml80sw2ldi5xmq1n6hb2qi1yf1f0q-fio-3.10/bin/fiologparser_hist.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python2.7"
/nix/store/p5iml80sw2ldi5xmq1n6hb2qi1yf1f0q-fio-3.10/bin/fio_jsonplus_clat2csv: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python2.7"
/nix/store/p5iml80sw2ldi5xmq1n6hb2qi1yf1f0q-fio-3.10/bin/genfio: interpreter directive changed from "/usr/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/p5iml80sw2ldi5xmq1n6hb2qi1yf1f0q-fio-3.10/bin/fiologparser.py: interpreter directive changed from "/usr/bin/python2.7" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python2.7"
/nix/store/p5iml80sw2ldi5xmq1n6hb2qi1yf1f0q-fio-3.10/bin/fio_generate_plots: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/p5iml80sw2ldi5xmq1n6hb2qi1yf1f0q-fio-3.10...
/nix/store/p5iml80sw2ldi5xmq1n6hb2qi1yf1f0q-fio-3.10
```

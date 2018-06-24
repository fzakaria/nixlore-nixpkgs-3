From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.21.1 -> 3.21.3
Date: Sun, 24 Jun 2018 02:56:20 +0000
Message-ID: <42474.c399724969@nixpkgs.nixlore.dev>
In-Reply-To: <42474@nixpkgs.nixlore.dev>
References: <42474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42474#issuecomment-399724969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42474&attempt_id=e61f0463-a834-419f-85e5-bb78867c166a)

Attempted: mopidy-iris

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mjdbg4b1idrnkjpmnmla3wrhcjz83vca-Mopidy-Iris-3.21.3
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mjdbg4b1idrnkjpmnmla3wrhcjz83vca-Mopidy-Iris-3.21.3/lib
patching script interpreter paths in /nix/store/mjdbg4b1idrnkjpmnmla3wrhcjz83vca-Mopidy-Iris-3.21.3
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
/nix/store/mjdbg4b1idrnkjpmnmla3wrhcjz83vca-Mopidy-Iris-3.21.3/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/mjdbg4b1idrnkjpmnmla3wrhcjz83vca-Mopidy-Iris-3.21.3...
/nix/store/mjdbg4b1idrnkjpmnmla3wrhcjz83vca-Mopidy-Iris-3.21.3
```

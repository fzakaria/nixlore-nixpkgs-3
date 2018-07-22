From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tesseract: split outputs
Date: Sun, 22 Jul 2018 21:08:18 +0000
Message-ID: <43973.c406896831@nixpkgs.nixlore.dev>
In-Reply-To: <43973@nixpkgs.nixlore.dev>
References: <43973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43973#issuecomment-406896831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43973&attempt_id=12c74b09-df4b-44c0-a414-7837e40e2335)

Attempted: tesseract

Partial log (click to expand)
```
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8l2myl8cnc4kc6885cj1asr2l0kdsc3b-tesseract-3.05.00/lib
patching script interpreter paths in /nix/store/8l2myl8cnc4kc6885cj1asr2l0kdsc3b-tesseract-3.05.00
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l1d30n7pyia5gizid6l349ybyy2vx060-tesseract-3.05.00-dev/lib
patching script interpreter paths in /nix/store/l1d30n7pyia5gizid6l349ybyy2vx060-tesseract-3.05.00-dev
gzipping man pages under /nix/store/a0k9rz7sbi8ia6qfqid5xy1abkw0yvrw-tesseract-3.05.00-man/share/man/
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/a0k9rz7sbi8ia6qfqid5xy1abkw0yvrw-tesseract-3.05.00-man
/nix/store/344kqc0rqghbxwwvhdqkavjzbhwrgrrz-tesseract-3.05.00-bin
```

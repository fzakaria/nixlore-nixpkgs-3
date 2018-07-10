From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks: 2018-05-14 -> 2018-7-10
Date: Tue, 10 Jul 2018 10:18:22 +0000
Message-ID: <43277.c403773839@nixpkgs.nixlore.dev>
In-Reply-To: <43277@nixpkgs.nixlore.dev>
References: <43277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43277#issuecomment-403773839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43277&attempt_id=3395a8ef-9723-4884-a309-3ab47d3cefa6)

Attempted: gomuks

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/scdxyzs82vlsh8h3wpfpl6daxv131jyy-gomuks-2018-07-10
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/scdxyzs82vlsh8h3wpfpl6daxv131jyy-gomuks-2018-07-10
/nix/store/scdxyzs82vlsh8h3wpfpl6daxv131jyy-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/build: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/scdxyzs82vlsh8h3wpfpl6daxv131jyy-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/ci: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/scdxyzs82vlsh8h3wpfpl6daxv131jyy-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/coverage: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/scdxyzs82vlsh8h3wpfpl6daxv131jyy-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/lint: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/scdxyzs82vlsh8h3wpfpl6daxv131jyy-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/package: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/scdxyzs82vlsh8h3wpfpl6daxv131jyy-gomuks-2018-07-10...
/nix/store/4510m1yr05n6kz00i865h5zvk4l08h8j-gomuks-2018-07-10-bin
```

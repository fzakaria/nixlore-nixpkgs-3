From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.5.0 -> 1.5.1
Date: Thu, 18 Oct 2018 16:33:44 +0000
Message-ID: <48671.c431077145@nixpkgs.nixlore.dev>
In-Reply-To: <48671@nixpkgs.nixlore.dev>
References: <48671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48671#issuecomment-431077145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48671&attempt_id=b1a17906-1899-44d8-915c-e3879bbb516b)

Attempted: imlib2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ac10qzx4imdb32rcqb2d8ylnygvs64g1-imlib2-1.5.1/lib
patching script interpreter paths in /nix/store/ac10qzx4imdb32rcqb2d8ylnygvs64g1-imlib2-1.5.1
checking for references to /build in /nix/store/ac10qzx4imdb32rcqb2d8ylnygvs64g1-imlib2-1.5.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/lyaja7hxj349fsv1wf7yjbqwss7rrksl-imlib2-1.5.1-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lyaja7hxj349fsv1wf7yjbqwss7rrksl-imlib2-1.5.1-dev/lib  /nix/store/lyaja7hxj349fsv1wf7yjbqwss7rrksl-imlib2-1.5.1-dev/bin
patching script interpreter paths in /nix/store/lyaja7hxj349fsv1wf7yjbqwss7rrksl-imlib2-1.5.1-dev
/nix/store/lyaja7hxj349fsv1wf7yjbqwss7rrksl-imlib2-1.5.1-dev/bin/imlib2-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lyaja7hxj349fsv1wf7yjbqwss7rrksl-imlib2-1.5.1-dev...
/nix/store/5a9qx06rqvsbx6ypdx01l3djnkn5cw2b-imlib2-1.5.1-bin
```

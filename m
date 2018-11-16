From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnash: remove gstreamer support
Date: Fri, 16 Nov 2018 23:51:19 +0000
Message-ID: <50481.c439563212@nixpkgs.nixlore.dev>
In-Reply-To: <50481@nixpkgs.nixlore.dev>
References: <50481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50481#issuecomment-439563212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50481&attempt_id=8a551450-263d-4c81-969e-013f3183ed7c)

Attempted: gnash

Partial log (click to expand)
```
shrinking /nix/store/13cvqrqgfhnj3g7p2qf4m7ih4qbiv5wb-gnash-0.8.11-2017-03-08/bin/gtk-gnash
shrinking /nix/store/13cvqrqgfhnj3g7p2qf4m7ih4qbiv5wb-gnash-0.8.11-2017-03-08/bin/eglinfo
gzipping man pages under /nix/store/13cvqrqgfhnj3g7p2qf4m7ih4qbiv5wb-gnash-0.8.11-2017-03-08/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/13cvqrqgfhnj3g7p2qf4m7ih4qbiv5wb-gnash-0.8.11-2017-03-08/lib  /nix/store/13cvqrqgfhnj3g7p2qf4m7ih4qbiv5wb-gnash-0.8.11-2017-03-08/bin
patching script interpreter paths in /nix/store/13cvqrqgfhnj3g7p2qf4m7ih4qbiv5wb-gnash-0.8.11-2017-03-08
/nix/store/13cvqrqgfhnj3g7p2qf4m7ih4qbiv5wb-gnash-0.8.11-2017-03-08/bin/gnash: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/13cvqrqgfhnj3g7p2qf4m7ih4qbiv5wb-gnash-0.8.11-2017-03-08/bin/gnash-gtk-launcher: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/13cvqrqgfhnj3g7p2qf4m7ih4qbiv5wb-gnash-0.8.11-2017-03-08...
/nix/store/13cvqrqgfhnj3g7p2qf4m7ih4qbiv5wb-gnash-0.8.11-2017-03-08
```

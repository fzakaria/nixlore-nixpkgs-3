From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedgnuplot: init at 1.49
Date: Wed, 27 Jun 2018 20:30:53 +0000
Message-ID: <42668.c400818857@nixpkgs.nixlore.dev>
In-Reply-To: <42668@nixpkgs.nixlore.dev>
References: <42668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42668#issuecomment-400818857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42668&attempt_id=809a499e-996b-44eb-99a1-67f060f23af9)

Attempted: feedgnuplot

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8dc8la9ws1qabalr0fslklg3ggqvks3z-perl-feedgnuplot-1.49/lib  /nix/store/8dc8la9ws1qabalr0fslklg3ggqvks3z-perl-feedgnuplot-1.49/bin
patching script interpreter paths in /nix/store/8dc8la9ws1qabalr0fslklg3ggqvks3z-perl-feedgnuplot-1.49
checking for references to /build in /nix/store/8dc8la9ws1qabalr0fslklg3ggqvks3z-perl-feedgnuplot-1.49...
shrinking RPATHs of ELF executables and libraries in /nix/store/9jh9sb1m9yx8k22cp1wapn7lxvabyk5b-perl-feedgnuplot-1.49-devdoc
gzipping man pages under /nix/store/9jh9sb1m9yx8k22cp1wapn7lxvabyk5b-perl-feedgnuplot-1.49-devdoc/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9jh9sb1m9yx8k22cp1wapn7lxvabyk5b-perl-feedgnuplot-1.49-devdoc
checking for references to /build in /nix/store/9jh9sb1m9yx8k22cp1wapn7lxvabyk5b-perl-feedgnuplot-1.49-devdoc...
/nix/store/8dc8la9ws1qabalr0fslklg3ggqvks3z-perl-feedgnuplot-1.49
```

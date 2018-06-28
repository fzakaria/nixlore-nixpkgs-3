From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedgnuplot: init at 1.49
Date: Thu, 28 Jun 2018 16:02:44 +0000
Message-ID: <42668.c401086351@nixpkgs.nixlore.dev>
In-Reply-To: <42668@nixpkgs.nixlore.dev>
References: <42668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42668#issuecomment-401086351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42668&attempt_id=de7a6a94-7da2-434a-ba86-09b9039d7405)

Attempted: feedgnuplot

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y34gl3k1vny317d1kq13smshpqhyb5j1-perl-feedgnuplot-1.49/lib  /nix/store/y34gl3k1vny317d1kq13smshpqhyb5j1-perl-feedgnuplot-1.49/bin
patching script interpreter paths in /nix/store/y34gl3k1vny317d1kq13smshpqhyb5j1-perl-feedgnuplot-1.49
checking for references to /build in /nix/store/y34gl3k1vny317d1kq13smshpqhyb5j1-perl-feedgnuplot-1.49...
shrinking RPATHs of ELF executables and libraries in /nix/store/63i6aym8r632rlflvwr375k50s29rg4w-perl-feedgnuplot-1.49-devdoc
gzipping man pages under /nix/store/63i6aym8r632rlflvwr375k50s29rg4w-perl-feedgnuplot-1.49-devdoc/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/63i6aym8r632rlflvwr375k50s29rg4w-perl-feedgnuplot-1.49-devdoc
checking for references to /build in /nix/store/63i6aym8r632rlflvwr375k50s29rg4w-perl-feedgnuplot-1.49-devdoc...
/nix/store/y34gl3k1vny317d1kq13smshpqhyb5j1-perl-feedgnuplot-1.49
```

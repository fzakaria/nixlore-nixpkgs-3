From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 18.05.00 -> 18.06.02
Date: Sun, 24 Jun 2018 07:57:06 +0000
Message-ID: <42503.c399737541@nixpkgs.nixlore.dev>
In-Reply-To: <42503@nixpkgs.nixlore.dev>
References: <42503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42503#issuecomment-399737541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42503&attempt_id=eb687f74-9329-4b1b-ae9a-e36070cfe9ec)

Attempted: fwts

Partial log (click to expand)
```
shrinking /nix/store/7vi7cl0r2xhmf95d3f30kpsq1rizmgpa-fwts-18.06.02/bin/fwts
shrinking /nix/store/7vi7cl0r2xhmf95d3f30kpsq1rizmgpa-fwts-18.06.02/lib/fwts/libfwtsacpica.so.1.0.0
shrinking /nix/store/7vi7cl0r2xhmf95d3f30kpsq1rizmgpa-fwts-18.06.02/lib/fwts/libfwts.so.1.0.0
shrinking /nix/store/7vi7cl0r2xhmf95d3f30kpsq1rizmgpa-fwts-18.06.02/lib/fwts/libfwtsiasl.so.1.0.0
gzipping man pages under /nix/store/7vi7cl0r2xhmf95d3f30kpsq1rizmgpa-fwts-18.06.02/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7vi7cl0r2xhmf95d3f30kpsq1rizmgpa-fwts-18.06.02/lib  /nix/store/7vi7cl0r2xhmf95d3f30kpsq1rizmgpa-fwts-18.06.02/bin
patching script interpreter paths in /nix/store/7vi7cl0r2xhmf95d3f30kpsq1rizmgpa-fwts-18.06.02
checking for references to /build in /nix/store/7vi7cl0r2xhmf95d3f30kpsq1rizmgpa-fwts-18.06.02...
/nix/store/7vi7cl0r2xhmf95d3f30kpsq1rizmgpa-fwts-18.06.02
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: 1.2.15.3 -> 3.1
Date: Tue, 27 Feb 2018 02:44:20 +0000
Message-ID: <35697.c368727875@nixpkgs.nixlore.dev>
In-Reply-To: <35697@nixpkgs.nixlore.dev>
References: <35697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35697#issuecomment-368727875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35697&attempt_id=668d8db5-76de-4d15-b61e-e28a1810da9c)

Partial log (click to expand)
```
shrinking /nix/store/41b4nh5ibh6pgs1lh4n6mvs21q6myccy-hamlib-3.1/lib/perl5/site_perl/5.24.3/aarch64-linux-thread-multi/auto/Hamlib/Hamlib.so
shrinking /nix/store/41b4nh5ibh6pgs1lh4n6mvs21q6myccy-hamlib-3.1/lib/libhamlib++.so.2.1.1
shrinking /nix/store/41b4nh5ibh6pgs1lh4n6mvs21q6myccy-hamlib-3.1/lib/libhamlib.so.2.1.1
gzipping man pages under /nix/store/41b4nh5ibh6pgs1lh4n6mvs21q6myccy-hamlib-3.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/41b4nh5ibh6pgs1lh4n6mvs21q6myccy-hamlib-3.1/lib  /nix/store/41b4nh5ibh6pgs1lh4n6mvs21q6myccy-hamlib-3.1/bin
patching script interpreter paths in /nix/store/41b4nh5ibh6pgs1lh4n6mvs21q6myccy-hamlib-3.1
/nix/store/41b4nh5ibh6pgs1lh4n6mvs21q6myccy-hamlib-3.1/lib/perl5/site_perl/5.24.3/aarch64-linux-thread-multi/perltest.pl: interpreter directive changed from "/usr/bin/perl -Iblib/arch -Iblib/lib" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl -Iblib/arch -Iblib/lib"
checking for references to /build in /nix/store/41b4nh5ibh6pgs1lh4n6mvs21q6myccy-hamlib-3.1...
/nix/store/41b4nh5ibh6pgs1lh4n6mvs21q6myccy-hamlib-3.1
```

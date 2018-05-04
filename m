From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutter: wrap `XDG_DATA_DIRS` with `hicolor-icon-theme`
Date: Fri, 04 May 2018 20:45:14 +0000
Message-ID: <39913.c386729728@nixpkgs.nixlore.dev>
In-Reply-To: <39913@nixpkgs.nixlore.dev>
References: <39913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39913#issuecomment-386729728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39913&attempt_id=80f43fe1-2cc4-4105-8391-b24b668f18a6)

Attempted: shutter

Partial log (click to expand)
```
/nix/store/w4zr2i7hd7f9kz134sislvq2bjxk89bl-shutter-0.94/share/shutter/resources/system/upload_plugins/upload/Imgur.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/w4zr2i7hd7f9kz134sislvq2bjxk89bl-shutter-0.94/share/shutter/resources/system/upload_plugins/upload/ITmages.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/w4zr2i7hd7f9kz134sislvq2bjxk89bl-shutter-0.94/share/shutter/resources/system/upload_plugins/upload/Minus.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/w4zr2i7hd7f9kz134sislvq2bjxk89bl-shutter-0.94/share/shutter/resources/system/upload_plugins/upload/ToileLibre.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/w4zr2i7hd7f9kz134sislvq2bjxk89bl-shutter-0.94/share/shutter/resources/system/upload_plugins/upload/TwitPic.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/w4zr2i7hd7f9kz134sislvq2bjxk89bl-shutter-0.94/share/shutter/resources/system/upload_plugins/upload/vgyme.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/w4zr2i7hd7f9kz134sislvq2bjxk89bl-shutter-0.94/share/shutter/resources/system/upload_plugins/upload/Dropbox.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/w4zr2i7hd7f9kz134sislvq2bjxk89bl-shutter-0.94/bin/.shutter-wrapped: interpreter directive changed from " /usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/w4zr2i7hd7f9kz134sislvq2bjxk89bl-shutter-0.94...
/nix/store/w4zr2i7hd7f9kz134sislvq2bjxk89bl-shutter-0.94
```

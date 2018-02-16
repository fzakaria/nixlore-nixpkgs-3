From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sayonara: init at 1.0.0-git5-20180115
Date: Fri, 16 Feb 2018 19:20:58 +0000
Message-ID: <35046.c366333210@nixpkgs.nixlore.dev>
In-Reply-To: <35046@nixpkgs.nixlore.dev>
References: <35046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35046#issuecomment-366333210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35046&attempt_id=95d50917-13fb-4041-b5b0-1a4ae8ac5990)

Partial log (click to expand)
```
shrinking /nix/store/qw3d5hs2i5v9qzilxxwvir2x6wap0j9b-sayonara-player-1.0.0-git5-20180115/bin/sayonara
shrinking /nix/store/qw3d5hs2i5v9qzilxxwvir2x6wap0j9b-sayonara-player-1.0.0-git5-20180115/lib/sayonara/libsayonara_somafm.so
shrinking /nix/store/qw3d5hs2i5v9qzilxxwvir2x6wap0j9b-sayonara-player-1.0.0-git5-20180115/lib/sayonara/libsayonara_soundcloud.so
gzipping man pages under /nix/store/qw3d5hs2i5v9qzilxxwvir2x6wap0j9b-sayonara-player-1.0.0-git5-20180115/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qw3d5hs2i5v9qzilxxwvir2x6wap0j9b-sayonara-player-1.0.0-git5-20180115/lib  /nix/store/qw3d5hs2i5v9qzilxxwvir2x6wap0j9b-sayonara-player-1.0.0-git5-20180115/bin 
patching script interpreter paths in /nix/store/qw3d5hs2i5v9qzilxxwvir2x6wap0j9b-sayonara-player-1.0.0-git5-20180115
checking for references to /tmp/nix-build-sayonara-player-1.0.0-git5-20180115.drv-0 in /nix/store/qw3d5hs2i5v9qzilxxwvir2x6wap0j9b-sayonara-player-1.0.0-git5-20180115...
postPatchMkspecs
/nix/store/qw3d5hs2i5v9qzilxxwvir2x6wap0j9b-sayonara-player-1.0.0-git5-20180115
```

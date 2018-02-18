From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sayonara: init at 1.0.0-git5-20180115
Date: Sun, 18 Feb 2018 12:41:33 +0000
Message-ID: <35046.c366513353@nixpkgs.nixlore.dev>
In-Reply-To: <35046@nixpkgs.nixlore.dev>
References: <35046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35046#issuecomment-366513353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35046&attempt_id=1b722519-0955-4ab4-9903-6c36974da396)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/abaxv089731bqyjzp1vppcm8k59gni92-sayonara-player-1.0.0-git5-20180115
shrinking /nix/store/abaxv089731bqyjzp1vppcm8k59gni92-sayonara-player-1.0.0-git5-20180115/bin/sayonara
shrinking /nix/store/abaxv089731bqyjzp1vppcm8k59gni92-sayonara-player-1.0.0-git5-20180115/lib/sayonara/libsayonara_soundcloud.so
shrinking /nix/store/abaxv089731bqyjzp1vppcm8k59gni92-sayonara-player-1.0.0-git5-20180115/lib/sayonara/libsayonara_somafm.so
gzipping man pages under /nix/store/abaxv089731bqyjzp1vppcm8k59gni92-sayonara-player-1.0.0-git5-20180115/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/abaxv089731bqyjzp1vppcm8k59gni92-sayonara-player-1.0.0-git5-20180115/lib  /nix/store/abaxv089731bqyjzp1vppcm8k59gni92-sayonara-player-1.0.0-git5-20180115/bin
patching script interpreter paths in /nix/store/abaxv089731bqyjzp1vppcm8k59gni92-sayonara-player-1.0.0-git5-20180115
checking for references to /build in /nix/store/abaxv089731bqyjzp1vppcm8k59gni92-sayonara-player-1.0.0-git5-20180115...
postPatchMkspecs
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lib: Fix #30902 on 18.03
Date: Wed, 04 Apr 2018 19:51:58 +0000
Message-ID: <37337.c378724145@nixpkgs.nixlore.dev>
In-Reply-To: <37337@nixpkgs.nixlore.dev>
References: <37337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37337#issuecomment-378724145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37337&attempt_id=7f2e9980-80e6-4600-b8ac-6ff44c091da7)

Attempted: ceph, dvdisaster, libatomic_ops, nethack, pharo, pond, robo3t, stdenv

Partial log (click to expand)
```
no configure script, doing nothing
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rylfpzclfzs6kc4nbyngq12fhbb565v3-pharo
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rylfpzclfzs6kc4nbyngq12fhbb565v3-pharo/bin
patching script interpreter paths in /nix/store/rylfpzclfzs6kc4nbyngq12fhbb565v3-pharo
/nix/store/rylfpzclfzs6kc4nbyngq12fhbb565v3-pharo/bin/pharo: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-pharo.drv-0 in /nix/store/rylfpzclfzs6kc4nbyngq12fhbb565v3-pharo...
```

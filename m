From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcdio: 0.93 -> 2.0.0
Date: Sat, 24 Feb 2018 16:48:27 +0000
Message-ID: <35474.c368241568@nixpkgs.nixlore.dev>
In-Reply-To: <35474@nixpkgs.nixlore.dev>
References: <35474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35474#issuecomment-368241568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35474&attempt_id=c8dd6197-9abc-4ce5-802d-d7598db301ca)

Partial log (click to expand)
```
gzipping man pages under /nix/store/wxxk8pkc9pda1h307hq73346pj5f043v-audacious-qt5-3.9/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wxxk8pkc9pda1h307hq73346pj5f043v-audacious-qt5-3.9/lib  /nix/store/wxxk8pkc9pda1h307hq73346pj5f043v-audacious-qt5-3.9/bin 
patching script interpreter paths in /nix/store/wxxk8pkc9pda1h307hq73346pj5f043v-audacious-qt5-3.9
checking for references to /tmp/nix-build-audacious-qt5-3.9.drv-0 in /nix/store/wxxk8pkc9pda1h307hq73346pj5f043v-audacious-qt5-3.9...
postPatchMkspecs
postPatchMkspecs
/nix/store/3fl7acq7c1i48jbn1k36sxn18vy2nsvi-audacious-3.9
/nix/store/wxxk8pkc9pda1h307hq73346pj5f043v-audacious-qt5-3.9
/nix/store/s9vr5b3rkza6k67b9s2zh32aj9yb865c-libcdio-2.0.0
```

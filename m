From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: fix build with glibc 2.27
Date: Thu, 12 Apr 2018 09:55:24 +0000
Message-ID: <38815.c380746257@nixpkgs.nixlore.dev>
In-Reply-To: <38815@nixpkgs.nixlore.dev>
References: <38815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38815#issuecomment-380746257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38815&attempt_id=a6e99056-006e-436c-981b-31a61544f829)

Attempted: avidemux

Partial log (click to expand)
```
shrinking /nix/store/28r772hv696ixldi96bvq04b3fyac2pc-avidemux-2.7.0/lib64/libADM_coreAudioDevice6.so
shrinking /nix/store/28r772hv696ixldi96bvq04b3fyac2pc-avidemux-2.7.0/bin/.avidemux3_cli-wrapped
shrinking /nix/store/28r772hv696ixldi96bvq04b3fyac2pc-avidemux-2.7.0/bin/.avidemux3_qt5-wrapped
shrinking /nix/store/28r772hv696ixldi96bvq04b3fyac2pc-avidemux-2.7.0/bin/.avidemux3_jobs_qt5-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/28r772hv696ixldi96bvq04b3fyac2pc-avidemux-2.7.0/lib64  /nix/store/28r772hv696ixldi96bvq04b3fyac2pc-avidemux-2.7.0/bin
patching script interpreter paths in /nix/store/28r772hv696ixldi96bvq04b3fyac2pc-avidemux-2.7.0
checking for references to /tmp/nix-build-avidemux-2.7.0.drv-0 in /nix/store/28r772hv696ixldi96bvq04b3fyac2pc-avidemux-2.7.0...
moving /nix/store/28r772hv696ixldi96bvq04b3fyac2pc-avidemux-2.7.0/lib64/* to /nix/store/28r772hv696ixldi96bvq04b3fyac2pc-avidemux-2.7.0/lib
/nix/store/28r772hv696ixldi96bvq04b3fyac2pc-avidemux-2.7.0
```

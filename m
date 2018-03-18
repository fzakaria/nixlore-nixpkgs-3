From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ofxhome: 0.3.1 -> 0.3.3
Date: Sun, 18 Mar 2018 14:22:46 +0000
Message-ID: <30263.c374003122@nixpkgs.nixlore.dev>
In-Reply-To: <30263@nixpkgs.nixlore.dev>
References: <30263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30263#issuecomment-374003122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30263&attempt_id=444dcb69-50df-408e-bcb0-2822feff3933)

Attempted: python2Packages.ofxclient, python3Packages.ofxclient

Partial log (click to expand)
```
/build/ofxclient-2.0.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qsm3dhh2y51hsqykk690575a68vfm78i-python3.6-ofxclient-2.0.3
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qsm3dhh2y51hsqykk690575a68vfm78i-python3.6-ofxclient-2.0.3/lib  /nix/store/qsm3dhh2y51hsqykk690575a68vfm78i-python3.6-ofxclient-2.0.3/bin
patching script interpreter paths in /nix/store/qsm3dhh2y51hsqykk690575a68vfm78i-python3.6-ofxclient-2.0.3
checking for references to /build in /nix/store/qsm3dhh2y51hsqykk690575a68vfm78i-python3.6-ofxclient-2.0.3...
wrapping `/nix/store/qsm3dhh2y51hsqykk690575a68vfm78i-python3.6-ofxclient-2.0.3/bin/ofxclient'...
/nix/store/lhzrxirws3d25fnbdzvmw35n3zxysm3f-python2.7-ofxclient-2.0.3
/nix/store/qsm3dhh2y51hsqykk690575a68vfm78i-python3.6-ofxclient-2.0.3
```

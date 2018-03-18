From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ofxhome: 0.3.1 -> 0.3.3
Date: Sun, 18 Mar 2018 11:39:46 +0000
Message-ID: <30263.c373991429@nixpkgs.nixlore.dev>
In-Reply-To: <30263@nixpkgs.nixlore.dev>
References: <30263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30263#issuecomment-373991429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30263&attempt_id=14b972be-384e-422f-a09e-21a226655415)

Attempted: python2Packages.ofxclient, python3Packages.ofxclient

Partial log (click to expand)
```
/build/ofxclient-2.0.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j9fpxqrw0gkj0q7hhcmwncywpc4yjk3w-python3.6-ofxclient-2.0.3
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j9fpxqrw0gkj0q7hhcmwncywpc4yjk3w-python3.6-ofxclient-2.0.3/lib  /nix/store/j9fpxqrw0gkj0q7hhcmwncywpc4yjk3w-python3.6-ofxclient-2.0.3/bin
patching script interpreter paths in /nix/store/j9fpxqrw0gkj0q7hhcmwncywpc4yjk3w-python3.6-ofxclient-2.0.3
checking for references to /build in /nix/store/j9fpxqrw0gkj0q7hhcmwncywpc4yjk3w-python3.6-ofxclient-2.0.3...
wrapping `/nix/store/j9fpxqrw0gkj0q7hhcmwncywpc4yjk3w-python3.6-ofxclient-2.0.3/bin/ofxclient'...
/nix/store/l27927zs0m23azdhjcpa1fy09cjzqp6w-python2.7-ofxclient-2.0.3
/nix/store/j9fpxqrw0gkj0q7hhcmwncywpc4yjk3w-python3.6-ofxclient-2.0.3
```

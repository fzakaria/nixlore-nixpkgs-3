From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcllib: 1.18 -> 1.19
Date: Wed, 28 Feb 2018 04:41:55 +0000
Message-ID: <36046.c369119764@nixpkgs.nixlore.dev>
In-Reply-To: <36046@nixpkgs.nixlore.dev>
References: <36046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36046#issuecomment-369119764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36046&attempt_id=7981e6e8-91eb-4dcf-ba93-78633d63b577)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/6125kc5ryhd9vxwf6j7bbdv57ajsi2hs-tcllib-1.19
/nix/store/6125kc5ryhd9vxwf6j7bbdv57ajsi2hs-tcllib-1.19/bin/nnslog: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/srn388g09hjfikkq8721x5qgdsr0fb07-tcl-8.6.6/bin/tclsh"
/nix/store/6125kc5ryhd9vxwf6j7bbdv57ajsi2hs-tcllib-1.19/bin/tcldocstrip: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/srn388g09hjfikkq8721x5qgdsr0fb07-tcl-8.6.6/bin/tclsh"
/nix/store/6125kc5ryhd9vxwf6j7bbdv57ajsi2hs-tcllib-1.19/bin/nns: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/srn388g09hjfikkq8721x5qgdsr0fb07-tcl-8.6.6/bin/tclsh"
/nix/store/6125kc5ryhd9vxwf6j7bbdv57ajsi2hs-tcllib-1.19/bin/pt: interpreter directive changed from "/usr/bin/env tclsh" to "/nix/store/srn388g09hjfikkq8721x5qgdsr0fb07-tcl-8.6.6/bin/tclsh"
/nix/store/6125kc5ryhd9vxwf6j7bbdv57ajsi2hs-tcllib-1.19/bin/dtplite: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/srn388g09hjfikkq8721x5qgdsr0fb07-tcl-8.6.6/bin/tclsh"
/nix/store/6125kc5ryhd9vxwf6j7bbdv57ajsi2hs-tcllib-1.19/bin/page: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/srn388g09hjfikkq8721x5qgdsr0fb07-tcl-8.6.6/bin/tclsh"
/nix/store/6125kc5ryhd9vxwf6j7bbdv57ajsi2hs-tcllib-1.19/bin/nnsd: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/srn388g09hjfikkq8721x5qgdsr0fb07-tcl-8.6.6/bin/tclsh"
checking for references to /tmp/nix-build-tcllib-1.19.drv-0 in /nix/store/6125kc5ryhd9vxwf6j7bbdv57ajsi2hs-tcllib-1.19...
/nix/store/6125kc5ryhd9vxwf6j7bbdv57ajsi2hs-tcllib-1.19
```

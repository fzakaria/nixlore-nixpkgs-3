From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcllib: 1.18 -> 1.19
Date: Wed, 28 Feb 2018 04:31:45 +0000
Message-ID: <36046.c369118378@nixpkgs.nixlore.dev>
In-Reply-To: <36046@nixpkgs.nixlore.dev>
References: <36046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36046#issuecomment-369118378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36046&attempt_id=628d5bf5-fdd3-4775-b135-c558cb418c0f)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/9ldysxd86flmj78xq02642wq4d2kcwv1-tcllib-1.19/lib  /nix/store/9ldysxd86flmj78xq02642wq4d2kcwv1-tcllib-1.19/bin
patching script interpreter paths in /nix/store/9ldysxd86flmj78xq02642wq4d2kcwv1-tcllib-1.19
/nix/store/9ldysxd86flmj78xq02642wq4d2kcwv1-tcllib-1.19/bin/page: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/l898cxpg4rh1ba6bkm6j7qhs3rxp6jxb-tcl-8.6.6/bin/tclsh"
/nix/store/9ldysxd86flmj78xq02642wq4d2kcwv1-tcllib-1.19/bin/tcldocstrip: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/l898cxpg4rh1ba6bkm6j7qhs3rxp6jxb-tcl-8.6.6/bin/tclsh"
/nix/store/9ldysxd86flmj78xq02642wq4d2kcwv1-tcllib-1.19/bin/pt: interpreter directive changed from "/usr/bin/env tclsh" to "/nix/store/l898cxpg4rh1ba6bkm6j7qhs3rxp6jxb-tcl-8.6.6/bin/tclsh"
/nix/store/9ldysxd86flmj78xq02642wq4d2kcwv1-tcllib-1.19/bin/nnslog: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/l898cxpg4rh1ba6bkm6j7qhs3rxp6jxb-tcl-8.6.6/bin/tclsh"
/nix/store/9ldysxd86flmj78xq02642wq4d2kcwv1-tcllib-1.19/bin/nnsd: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/l898cxpg4rh1ba6bkm6j7qhs3rxp6jxb-tcl-8.6.6/bin/tclsh"
/nix/store/9ldysxd86flmj78xq02642wq4d2kcwv1-tcllib-1.19/bin/dtplite: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/l898cxpg4rh1ba6bkm6j7qhs3rxp6jxb-tcl-8.6.6/bin/tclsh"
/nix/store/9ldysxd86flmj78xq02642wq4d2kcwv1-tcllib-1.19/bin/nns: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/l898cxpg4rh1ba6bkm6j7qhs3rxp6jxb-tcl-8.6.6/bin/tclsh"
/nix/store/9ldysxd86flmj78xq02642wq4d2kcwv1-tcllib-1.19
```

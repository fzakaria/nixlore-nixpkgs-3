From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: 0.10.7 -> 0.11.1
Date: Thu, 24 May 2018 15:52:47 +0000
Message-ID: <41027.c391765826@nixpkgs.nixlore.dev>
In-Reply-To: <41027@nixpkgs.nixlore.dev>
References: <41027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41027#issuecomment-391765826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41027&attempt_id=a670efd6-d335-4494-aedf-cc28163ef590)

Attempted: qtile

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/fih5pxxymqwhnjs9jhg939ha1z2mqckh-qtile-0.11.1/lib  /nix/store/fih5pxxymqwhnjs9jhg939ha1z2mqckh-qtile-0.11.1/bin
patching script interpreter paths in /nix/store/fih5pxxymqwhnjs9jhg939ha1z2mqckh-qtile-0.11.1
/nix/store/fih5pxxymqwhnjs9jhg939ha1z2mqckh-qtile-0.11.1/bin/iqshell: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/fih5pxxymqwhnjs9jhg939ha1z2mqckh-qtile-0.11.1/bin/dqcmd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/fih5pxxymqwhnjs9jhg939ha1z2mqckh-qtile-0.11.1...
wrapping `/nix/store/fih5pxxymqwhnjs9jhg939ha1z2mqckh-qtile-0.11.1/bin/qtile-run'...
wrapping `/nix/store/fih5pxxymqwhnjs9jhg939ha1z2mqckh-qtile-0.11.1/bin/qcmd'...
wrapping `/nix/store/fih5pxxymqwhnjs9jhg939ha1z2mqckh-qtile-0.11.1/bin/qshell'...
wrapping `/nix/store/fih5pxxymqwhnjs9jhg939ha1z2mqckh-qtile-0.11.1/bin/.qtile-wrapped'...
wrapping `/nix/store/fih5pxxymqwhnjs9jhg939ha1z2mqckh-qtile-0.11.1/bin/qtile-top'...
```

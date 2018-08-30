From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.2.3 -> 2.2.4
Date: Thu, 30 Aug 2018 16:16:40 +0000
Message-ID: <45793.c417377839@nixpkgs.nixlore.dev>
In-Reply-To: <45793@nixpkgs.nixlore.dev>
References: <45793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45793#issuecomment-417377839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45793&attempt_id=c80c9daf-e227-49f0-bae2-b933e9453cc8)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/6dwx6cjxp3xnrhabkapg07lysarfjc5r-urh-2.2.4/lib/python3.6/site-packages/urh/cythonext/signal_functions.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/6dwx6cjxp3xnrhabkapg07lysarfjc5r-urh-2.2.4/lib/python3.6/site-packages/urh/cythonext/path_creator.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/6dwx6cjxp3xnrhabkapg07lysarfjc5r-urh-2.2.4/lib/python3.6/site-packages/urh/cythonext/util.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6dwx6cjxp3xnrhabkapg07lysarfjc5r-urh-2.2.4/lib  /nix/store/6dwx6cjxp3xnrhabkapg07lysarfjc5r-urh-2.2.4/bin
patching script interpreter paths in /nix/store/6dwx6cjxp3xnrhabkapg07lysarfjc5r-urh-2.2.4
checking for references to /build in /nix/store/6dwx6cjxp3xnrhabkapg07lysarfjc5r-urh-2.2.4...
wrapping `/nix/store/6dwx6cjxp3xnrhabkapg07lysarfjc5r-urh-2.2.4/bin/urh'...
wrapping `/nix/store/6dwx6cjxp3xnrhabkapg07lysarfjc5r-urh-2.2.4/bin/urh_cli'...
postPatchMkspecs
```

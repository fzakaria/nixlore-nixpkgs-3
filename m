From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbc: 2.9.5 -> 2.9.9
Date: Sun, 25 Feb 2018 22:30:44 +0000
Message-ID: <35583.c368351318@nixpkgs.nixlore.dev>
In-Reply-To: <35583@nixpkgs.nixlore.dev>
References: <35583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35583#issuecomment-368351318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35583&attempt_id=14bb94ab-6759-4e6c-b4ce-8a3efc239419)

Partial log (click to expand)
```
shrinking /nix/store/7q93md698w3bnl212mk38rq2l6k7wav6-cbc-2.9.9/lib/libOsiClp.so.1.13.11
shrinking /nix/store/7q93md698w3bnl212mk38rq2l6k7wav6-cbc-2.9.9/lib/libCgl.so.1.9.10
shrinking /nix/store/7q93md698w3bnl212mk38rq2l6k7wav6-cbc-2.9.9/lib/libClpSolver.so.1.13.11
shrinking /nix/store/7q93md698w3bnl212mk38rq2l6k7wav6-cbc-2.9.9/lib/libClp.so.1.13.11
shrinking /nix/store/7q93md698w3bnl212mk38rq2l6k7wav6-cbc-2.9.9/lib/libOsiCbc.so.3.9.9
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7q93md698w3bnl212mk38rq2l6k7wav6-cbc-2.9.9/lib  /nix/store/7q93md698w3bnl212mk38rq2l6k7wav6-cbc-2.9.9/bin 
patching script interpreter paths in /nix/store/7q93md698w3bnl212mk38rq2l6k7wav6-cbc-2.9.9
checking for references to /tmp/nix-build-cbc-2.9.9.drv-0 in /nix/store/7q93md698w3bnl212mk38rq2l6k7wav6-cbc-2.9.9...
/nix/store/7q93md698w3bnl212mk38rq2l6k7wav6-cbc-2.9.9
```

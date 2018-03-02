From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pitivi:_0.96_=E2=86=92_0.99?=
Date: Fri, 02 Mar 2018 06:42:19 +0000
Message-ID: <36201.c369836248@nixpkgs.nixlore.dev>
In-Reply-To: <36201@nixpkgs.nixlore.dev>
References: <36201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36201#issuecomment-369836248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36201&attempt_id=9f5cd4c3-38b8-41fd-9b68-97947d852d38)

Partial log (click to expand)
```
Wrapping program /nix/store/nnjbfnx87h20vwsdbkyj3ii8rlk63sf6-pitivi-0.99/bin/pitivi
shrinking RPATHs of ELF executables and libraries in /nix/store/nnjbfnx87h20vwsdbkyj3ii8rlk63sf6-pitivi-0.99
shrinking /nix/store/nnjbfnx87h20vwsdbkyj3ii8rlk63sf6-pitivi-0.99/lib/pitivi/python/pitivi/timeline/renderer.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nnjbfnx87h20vwsdbkyj3ii8rlk63sf6-pitivi-0.99/lib  /nix/store/nnjbfnx87h20vwsdbkyj3ii8rlk63sf6-pitivi-0.99/bin 
patching script interpreter paths in /nix/store/nnjbfnx87h20vwsdbkyj3ii8rlk63sf6-pitivi-0.99
/nix/store/nnjbfnx87h20vwsdbkyj3ii8rlk63sf6-pitivi-0.99/bin/.pitivi-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
checking for references to /tmp/nix-build-pitivi-0.99.drv-0 in /nix/store/nnjbfnx87h20vwsdbkyj3ii8rlk63sf6-pitivi-0.99...
wrapping `/nix/store/nnjbfnx87h20vwsdbkyj3ii8rlk63sf6-pitivi-0.99/bin/.pitivi-wrapped'...
/nix/store/nnjbfnx87h20vwsdbkyj3ii8rlk63sf6-pitivi-0.99
```

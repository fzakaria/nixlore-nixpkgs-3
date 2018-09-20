From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.6 -> 3.7
Date: Thu, 20 Sep 2018 19:52:54 +0000
Message-ID: <47044.c423311349@nixpkgs.nixlore.dev>
In-Reply-To: <47044@nixpkgs.nixlore.dev>
References: <47044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47044#issuecomment-423311349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47044&attempt_id=41498491-1eb4-440f-a54d-46f10ce32e60)

Attempted: googler

Partial log (click to expand)
```
rm -f googler.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m4jcymfas16dyjl105gyy7ydfii7q7d8-googler-3.7
gzipping man pages under /nix/store/m4jcymfas16dyjl105gyy7ydfii7q7d8-googler-3.7/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m4jcymfas16dyjl105gyy7ydfii7q7d8-googler-3.7/bin
patching script interpreter paths in /nix/store/m4jcymfas16dyjl105gyy7ydfii7q7d8-googler-3.7
/nix/store/m4jcymfas16dyjl105gyy7ydfii7q7d8-googler-3.7/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/m4jcymfas16dyjl105gyy7ydfii7q7d8-googler-3.7...
/nix/store/m4jcymfas16dyjl105gyy7ydfii7q7d8-googler-3.7
```

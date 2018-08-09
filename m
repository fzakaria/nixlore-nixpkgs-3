From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: 2.0.6 -> 2.0.10
Date: Thu, 09 Aug 2018 18:54:41 +0000
Message-ID: <44832.c411860638@nixpkgs.nixlore.dev>
In-Reply-To: <44832@nixpkgs.nixlore.dev>
References: <44832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44832#issuecomment-411860638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44832&attempt_id=fb51e8b2-f2a4-42e3-ab38-029429f73e71)

Attempted: waf

Partial log (click to expand)
```
   adding waflib/extras/__init__.py as waflib/extras/__init__.py
Waf: Leaving directory `/build/source/build'
'build' finished successfully (1.316s)
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/icj69bbmj9lks7kihsiy81nw1k8qwily-waf-2.0.10
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/icj69bbmj9lks7kihsiy81nw1k8qwily-waf-2.0.10
/nix/store/icj69bbmj9lks7kihsiy81nw1k8qwily-waf-2.0.10: interpreter directive changed from "/usr/bin/env python" to "/nix/store/vydv641m4qrlsdhcd537qkw00q843cr5-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/icj69bbmj9lks7kihsiy81nw1k8qwily-waf-2.0.10...
```

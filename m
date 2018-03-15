From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: 2.0.4 -> 2.0.6
Date: Thu, 15 Mar 2018 19:51:53 +0000
Message-ID: <37142.c373502008@nixpkgs.nixlore.dev>
In-Reply-To: <37142@nixpkgs.nixlore.dev>
References: <37142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37142#issuecomment-373502008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37142&attempt_id=b3dda7db-2c32-4763-b23d-a5255fecc0e0)

Attempted: waf

Partial log (click to expand)
```
   adding waflib/extras/__init__.py as waflib/extras/__init__.py
   adding waflib/extras/compat15.py as waflib/extras/compat15.py
Waf: Leaving directory `/private/tmp/nix-build-waf-2.0.6.drv-0/waf-2.0.6/build'
'build' finished successfully (0.503s)
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bv7pdc26lzh48x3icphzm43pcm78vv5g-waf-2.0.6
/nix/store/bv7pdc26lzh48x3icphzm43pcm78vv5g-waf-2.0.6: interpreter directive changed from "/usr/bin/env python" to "/nix/store/4llw0i5jbb7p5n0r58w9z0azqgx5wk09-python-2.7.14/bin/python"
/nix/store/bv7pdc26lzh48x3icphzm43pcm78vv5g-waf-2.0.6
```

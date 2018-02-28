From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: 1.9.0 -> 2.0.4
Date: Wed, 28 Feb 2018 05:10:50 +0000
Message-ID: <36087.c369123651@nixpkgs.nixlore.dev>
In-Reply-To: <36087@nixpkgs.nixlore.dev>
References: <36087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36087#issuecomment-369123651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36087&attempt_id=bde46830-bf4c-4d6e-b6c0-593fd4b6d777)

Partial log (click to expand)
```
   adding waflib/Tools/xlcxx.py as waflib/Tools/xlcxx.py
   adding waflib/extras/__init__.py as waflib/extras/__init__.py
   adding waflib/extras/compat15.py as waflib/extras/compat15.py
Waf: Leaving directory `/private/tmp/nix-build-waf-2.0.4.drv-0/waf-2.0.4/build'
'build' finished successfully (0.511s)
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/q95ilkb1hqazs90fxi2vw0zdv9hkzd46-waf-2.0.4
/nix/store/q95ilkb1hqazs90fxi2vw0zdv9hkzd46-waf-2.0.4: interpreter directive changed from "/usr/bin/env python" to "/nix/store/4llw0i5jbb7p5n0r58w9z0azqgx5wk09-python-2.7.14/bin/python"
```

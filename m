From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: 2.0.4 -> 2.0.6
Date: Thu, 15 Mar 2018 19:52:08 +0000
Message-ID: <37142.c373502083@nixpkgs.nixlore.dev>
In-Reply-To: <37142@nixpkgs.nixlore.dev>
References: <37142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37142#issuecomment-373502083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37142&attempt_id=b01c2a2d-bd36-49c1-a7c0-ba9088b1ce72)

Attempted: waf

Partial log (click to expand)
```
Waf: Leaving directory `/build/waf-2.0.6/build'
'build' finished successfully (2.227s)
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5rgayqfl64bn9pyrfsc9kcm2c4vdqybi-waf-2.0.6
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/5rgayqfl64bn9pyrfsc9kcm2c4vdqybi-waf-2.0.6
/nix/store/5rgayqfl64bn9pyrfsc9kcm2c4vdqybi-waf-2.0.6: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
checking for references to /build in /nix/store/5rgayqfl64bn9pyrfsc9kcm2c4vdqybi-waf-2.0.6...
/nix/store/5rgayqfl64bn9pyrfsc9kcm2c4vdqybi-waf-2.0.6
```

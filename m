From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: 2.0.4 -> 2.0.6
Date: Thu, 15 Mar 2018 19:51:58 +0000
Message-ID: <37142.c373502044@nixpkgs.nixlore.dev>
In-Reply-To: <37142@nixpkgs.nixlore.dev>
References: <37142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37142#issuecomment-373502044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37142&attempt_id=43b12e38-c2fd-4e13-9a2c-e47afb65b9b3)

Attempted: waf

Partial log (click to expand)
```
Waf: Leaving directory `/build/waf-2.0.6/build'
'build' finished successfully (3.010s)
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mibg8wk9ayxrydi1q1k0svm0wx47s4vi-waf-2.0.6
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/mibg8wk9ayxrydi1q1k0svm0wx47s4vi-waf-2.0.6
/nix/store/mibg8wk9ayxrydi1q1k0svm0wx47s4vi-waf-2.0.6: interpreter directive changed from "/usr/bin/env python" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python"
checking for references to /build in /nix/store/mibg8wk9ayxrydi1q1k0svm0wx47s4vi-waf-2.0.6...
/nix/store/mibg8wk9ayxrydi1q1k0svm0wx47s4vi-waf-2.0.6
```

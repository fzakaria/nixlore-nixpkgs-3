From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Sun, 23 Sep 2018 19:00:43 +0000
Message-ID: <46888.c423839355@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-423839355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46888&attempt_id=d69dc44f-e351-46ad-8063-b916748d6dd5)

Attempted: llvm_7

Partial log (click to expand)
```
/nix/store/hk51r8kfyqrs7fvgxqlpvw2kbl2z2bzi-llvm-7.0.0-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python2.7"
/nix/store/hk51r8kfyqrs7fvgxqlpvw2kbl2z2bzi-llvm-7.0.0-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/hk51r8kfyqrs7fvgxqlpvw2kbl2z2bzi-llvm-7.0.0-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/pvs33rn13x2jjn9bb9fldhaj9n4xjwha-llvm-7.0.0-lib
shrinking /nix/store/pvs33rn13x2jjn9bb9fldhaj9n4xjwha-llvm-7.0.0-lib/lib/libLLVM-7.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvs33rn13x2jjn9bb9fldhaj9n4xjwha-llvm-7.0.0-lib/lib
patching script interpreter paths in /nix/store/pvs33rn13x2jjn9bb9fldhaj9n4xjwha-llvm-7.0.0-lib
checking for references to /build in /nix/store/pvs33rn13x2jjn9bb9fldhaj9n4xjwha-llvm-7.0.0-lib...
/nix/store/7hnwpgmcka2f65x44ccvhr561nla92bn-llvm-7.0.0
```

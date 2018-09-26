From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] include-what-you-use: 0.8 -> 0.10
Date: Wed, 26 Sep 2018 19:15:37 +0000
Message-ID: <47403.c424836824@nixpkgs.nixlore.dev>
In-Reply-To: <47403@nixpkgs.nixlore.dev>
References: <47403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47403#issuecomment-424836824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47403&attempt_id=01c7f9b2-6a17-4a31-8cd5-fa4ae98b7871)

Attempted: include-what-you-use

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ys8wnhpxkipynrkycr7l7yvbvs7fs1x1-include-what-you-use-0.10
shrinking /nix/store/ys8wnhpxkipynrkycr7l7yvbvs7fs1x1-include-what-you-use-0.10/bin/include-what-you-use
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ys8wnhpxkipynrkycr7l7yvbvs7fs1x1-include-what-you-use-0.10/bin
patching script interpreter paths in /nix/store/ys8wnhpxkipynrkycr7l7yvbvs7fs1x1-include-what-you-use-0.10
/nix/store/ys8wnhpxkipynrkycr7l7yvbvs7fs1x1-include-what-you-use-0.10/bin/iwyu_tool.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
/nix/store/ys8wnhpxkipynrkycr7l7yvbvs7fs1x1-include-what-you-use-0.10/bin/fix_includes.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
checking for references to /build in /nix/store/ys8wnhpxkipynrkycr7l7yvbvs7fs1x1-include-what-you-use-0.10...
/nix/store/ys8wnhpxkipynrkycr7l7yvbvs7fs1x1-include-what-you-use-0.10
```

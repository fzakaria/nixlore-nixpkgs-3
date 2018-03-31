From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.8.0 -> 27.8.3
Date: Sat, 31 Mar 2018 08:30:20 +0000
Message-ID: <38189.c377676651@nixpkgs.nixlore.dev>
In-Reply-To: <38189@nixpkgs.nixlore.dev>
References: <38189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38189#issuecomment-377676651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38189&attempt_id=59478257-ff56-4f41-8227-f5975ce40693)

Attempted: palemoon

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/jnhd2rzskaad61xh3d3rs63hjy8cwi7y-palemoon-27.8.3
/nix/store/jnhd2rzskaad61xh3d3rs63hjy8cwi7y-palemoon-27.8.3/lib/palemoon-devel-27.8.3/sdk/bin/typelib.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/jnhd2rzskaad61xh3d3rs63hjy8cwi7y-palemoon-27.8.3/lib/palemoon-devel-27.8.3/sdk/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/jnhd2rzskaad61xh3d3rs63hjy8cwi7y-palemoon-27.8.3/lib/palemoon-devel-27.8.3/sdk/bin/header.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/jnhd2rzskaad61xh3d3rs63hjy8cwi7y-palemoon-27.8.3/lib/palemoon-devel-27.8.3/sdk/bin/xpidl.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/jnhd2rzskaad61xh3d3rs63hjy8cwi7y-palemoon-27.8.3/lib/palemoon-devel-27.8.3/sdk/bin/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/jnhd2rzskaad61xh3d3rs63hjy8cwi7y-palemoon-27.8.3/lib/palemoon-devel-27.8.3/sdk/bin/xpt.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/jnhd2rzskaad61xh3d3rs63hjy8cwi7y-palemoon-27.8.3/lib/palemoon-27.8.3/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/jnhd2rzskaad61xh3d3rs63hjy8cwi7y-palemoon-27.8.3...
/nix/store/jnhd2rzskaad61xh3d3rs63hjy8cwi7y-palemoon-27.8.3
```

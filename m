From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Palemoon: 27.9.2 -> 27.9.4
Date: Tue, 07 Aug 2018 21:26:51 +0000
Message-ID: <44502.c411208210@nixpkgs.nixlore.dev>
In-Reply-To: <44502@nixpkgs.nixlore.dev>
References: <44502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44502#issuecomment-411208210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44502&attempt_id=13b2bb66-0a5d-4a66-bb02-a20480cf1769)

Attempted: palemoon

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/hk679lqjc4rfai25d14a76hd06civyqg-palemoon-27.9.4
/nix/store/hk679lqjc4rfai25d14a76hd06civyqg-palemoon-27.9.4/lib/palemoon-devel-27.9.4/sdk/bin/xpt.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7sbvn0wgv7hsnxpss1jba723kx5nz6d4-python-2.7.15/bin/python"
/nix/store/hk679lqjc4rfai25d14a76hd06civyqg-palemoon-27.9.4/lib/palemoon-devel-27.9.4/sdk/bin/header.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7sbvn0wgv7hsnxpss1jba723kx5nz6d4-python-2.7.15/bin/python"
/nix/store/hk679lqjc4rfai25d14a76hd06civyqg-palemoon-27.9.4/lib/palemoon-devel-27.9.4/sdk/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/hk679lqjc4rfai25d14a76hd06civyqg-palemoon-27.9.4/lib/palemoon-devel-27.9.4/sdk/bin/xpidl.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7sbvn0wgv7hsnxpss1jba723kx5nz6d4-python-2.7.15/bin/python"
/nix/store/hk679lqjc4rfai25d14a76hd06civyqg-palemoon-27.9.4/lib/palemoon-devel-27.9.4/sdk/bin/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/hk679lqjc4rfai25d14a76hd06civyqg-palemoon-27.9.4/lib/palemoon-devel-27.9.4/sdk/bin/typelib.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7sbvn0wgv7hsnxpss1jba723kx5nz6d4-python-2.7.15/bin/python"
/nix/store/hk679lqjc4rfai25d14a76hd06civyqg-palemoon-27.9.4/lib/palemoon-27.9.4/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hk679lqjc4rfai25d14a76hd06civyqg-palemoon-27.9.4...
/nix/store/hk679lqjc4rfai25d14a76hd06civyqg-palemoon-27.9.4
```

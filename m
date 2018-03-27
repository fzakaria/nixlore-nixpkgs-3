From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: 0.22.2 -> 0.22.3
Date: Tue, 27 Mar 2018 17:08:50 +0000
Message-ID: <37916.c376602070@nixpkgs.nixlore.dev>
In-Reply-To: <37916@nixpkgs.nixlore.dev>
References: <37916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37916#issuecomment-376602070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37916&attempt_id=f69e70e7-41d9-421b-9fd5-62883baf5ce7)

Attempted: enlightenment

Partial log (click to expand)
```
shrinking /nix/store/hx5sbsy81qk9nrvx1761m2dzihlkscl1-enlightenment-0.22.3/lib/enlightenment/modules/conf_theme/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/hx5sbsy81qk9nrvx1761m2dzihlkscl1-enlightenment-0.22.3/lib/enlightenment/modules/conf_intl/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/hx5sbsy81qk9nrvx1761m2dzihlkscl1-enlightenment-0.22.3/lib/enlightenment/modules/conf_display/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/hx5sbsy81qk9nrvx1761m2dzihlkscl1-enlightenment-0.22.3/lib/enlightenment/modules/conf_bindings/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/hx5sbsy81qk9nrvx1761m2dzihlkscl1-enlightenment-0.22.3/lib/enlightenment/modules/lokker/linux-gnu-x86_64-0.22/module.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hx5sbsy81qk9nrvx1761m2dzihlkscl1-enlightenment-0.22.3/lib  /nix/store/hx5sbsy81qk9nrvx1761m2dzihlkscl1-enlightenment-0.22.3/bin
patching script interpreter paths in /nix/store/hx5sbsy81qk9nrvx1761m2dzihlkscl1-enlightenment-0.22.3
/nix/store/hx5sbsy81qk9nrvx1761m2dzihlkscl1-enlightenment-0.22.3/bin/enlightenment_remote: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hx5sbsy81qk9nrvx1761m2dzihlkscl1-enlightenment-0.22.3...
```

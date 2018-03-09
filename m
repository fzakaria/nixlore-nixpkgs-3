From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.9 -> 0.23.10
Date: Fri, 09 Mar 2018 15:42:44 +0000
Message-ID: <36653.c371849155@nixpkgs.nixlore.dev>
In-Reply-To: <36653@nixpkgs.nixlore.dev>
References: <36653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36653#issuecomment-371849155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36653&attempt_id=92fcd2c3-9f97-49dc-a1c8-b98f445cbc79)

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/msljz8b2ljkr2d2mid10drb3nx73axsd-p11-kit-0.23.10-dev/lib/pkgconfig/p11-kit-1.pc' includedir to output /nix/store/msljz8b2ljkr2d2mid10drb3nx73axsd-p11-kit-0.23.10-dev
strip is /nix/store/sd1yb0p2yx3ak2qkz1a687zw5zlmbnzg-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8gwhi6qjglcl3yqwvacw2cq2yfadpymp-p11-kit-0.23.10/lib  /nix/store/8gwhi6qjglcl3yqwvacw2cq2yfadpymp-p11-kit-0.23.10/libexec
patching script interpreter paths in /nix/store/8gwhi6qjglcl3yqwvacw2cq2yfadpymp-p11-kit-0.23.10
/nix/store/8gwhi6qjglcl3yqwvacw2cq2yfadpymp-p11-kit-0.23.10/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/fciy16c6mxhzj222vxj5yhlhjv2j0k78-bash-4.4-p12/bin/sh"
strip is /nix/store/sd1yb0p2yx3ak2qkz1a687zw5zlmbnzg-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/msljz8b2ljkr2d2mid10drb3nx73axsd-p11-kit-0.23.10-dev/lib  /nix/store/msljz8b2ljkr2d2mid10drb3nx73axsd-p11-kit-0.23.10-dev/bin
patching script interpreter paths in /nix/store/msljz8b2ljkr2d2mid10drb3nx73axsd-p11-kit-0.23.10-dev
/nix/store/8gwhi6qjglcl3yqwvacw2cq2yfadpymp-p11-kit-0.23.10
```

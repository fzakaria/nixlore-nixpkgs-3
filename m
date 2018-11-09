From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfbview: 0.5.5 -> 0.5.6
Date: Fri, 09 Nov 2018 23:28:33 +0000
Message-ID: <50085.c437527452@nixpkgs.nixlore.dev>
In-Reply-To: <50085@nixpkgs.nixlore.dev>
References: <50085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50085#issuecomment-437527452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50085&attempt_id=4a8cd741-f6e9-4aab-9725-448d98d126f6)

Attempted: jfbview

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sm04mjx0nhwk33zzdravv2662af9f5yb-jfbview-0.5.6
shrinking /nix/store/sm04mjx0nhwk33zzdravv2662af9f5yb-jfbview-0.5.6/bin/jfbview
shrinking /nix/store/sm04mjx0nhwk33zzdravv2662af9f5yb-jfbview-0.5.6/bin/jpdfcat
shrinking /nix/store/sm04mjx0nhwk33zzdravv2662af9f5yb-jfbview-0.5.6/bin/jpdfgrep
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sm04mjx0nhwk33zzdravv2662af9f5yb-jfbview-0.5.6/bin
patching script interpreter paths in /nix/store/sm04mjx0nhwk33zzdravv2662af9f5yb-jfbview-0.5.6
checking for references to /build in /nix/store/sm04mjx0nhwk33zzdravv2662af9f5yb-jfbview-0.5.6...
/nix/store/sm04mjx0nhwk33zzdravv2662af9f5yb-jfbview-0.5.6
```

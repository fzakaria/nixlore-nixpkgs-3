From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Thu, 22 Mar 2018 18:36:45 +0000
Message-ID: <37589.c375414280@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375414280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=a0435ff5-b3bd-4a22-83a5-cf2c8118736d)

Attempted: guile_2_2, guile_2_0

The following builds were skipped because they don't evaluate on aarch64-linux: lilypond, guile_1_8

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4kxydkal37n5wnk5z7v45br337mdrnkl-guile-2.0.13-dev/lib
patching script interpreter paths in /nix/store/4kxydkal37n5wnk5z7v45br337mdrnkl-guile-2.0.13-dev
checking for references to /build in /nix/store/4kxydkal37n5wnk5z7v45br337mdrnkl-guile-2.0.13-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/2lrikyrahy7jvycxsr95ngp4mj7r8yk0-guile-2.0.13-info
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2lrikyrahy7jvycxsr95ngp4mj7r8yk0-guile-2.0.13-info
checking for references to /build in /nix/store/2lrikyrahy7jvycxsr95ngp4mj7r8yk0-guile-2.0.13-info...
/nix/store/vy4n5mzr9wccbgd413x9cck65xhmmgkv-guile-2.2.3
/nix/store/ir9w1jmgka31v0b38n5jxirbiqd8iwg3-guile-2.0.13
```

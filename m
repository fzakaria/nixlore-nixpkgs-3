From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent: 2.6.6 -> 2.6.9
Date: Fri, 16 Feb 2018 17:37:49 +0000
Message-ID: <35033.c366305214@nixpkgs.nixlore.dev>
In-Reply-To: <35033@nixpkgs.nixlore.dev>
References: <35033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35033#issuecomment-366305214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35033&attempt_id=562da70a-14cc-42ea-83b9-cde0da3ecfbb)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gbjf94zhl8ldza3fij9cj0m723n08gdn-buildkite-agent-2.6.9-bin
shrinking /nix/store/gbjf94zhl8ldza3fij9cj0m723n08gdn-buildkite-agent-2.6.9-bin/bin/.buildkite-agent-wrapped
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gbjf94zhl8ldza3fij9cj0m723n08gdn-buildkite-agent-2.6.9-bin/libexec  /nix/store/gbjf94zhl8ldza3fij9cj0m723n08gdn-buildkite-agent-2.6.9-bin/bin
patching script interpreter paths in /nix/store/gbjf94zhl8ldza3fij9cj0m723n08gdn-buildkite-agent-2.6.9-bin
checking for references to /build in /nix/store/gbjf94zhl8ldza3fij9cj0m723n08gdn-buildkite-agent-2.6.9-bin...
wrapper script /nix/store/gbjf94zhl8ldza3fij9cj0m723n08gdn-buildkite-agent-2.6.9-bin/bin/buildkite-agent contains a forbidden reference to /build
builder for '/nix/store/2cx91saqhij3h3ig50drvvhm4v0sw5zr-buildkite-agent-2.6.9.drv' failed with exit code 1
error: build of '/nix/store/2cx91saqhij3h3ig50drvvhm4v0sw5zr-buildkite-agent-2.6.9.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: fix hang on reconfiguring audio
Date: Sun, 21 Oct 2018 14:25:57 +0000
Message-ID: <48774.c431673335@nixpkgs.nixlore.dev>
In-Reply-To: <48774@nixpkgs.nixlore.dev>
References: <48774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48774#issuecomment-431673335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48774&attempt_id=963e65e3-614f-4102-a0fd-3445960226d1)

Attempted: mumble

Partial log (click to expand)
```
shrinking /nix/store/3l6xbvahb8m7yxz3w770z8mdxjlx6l2j-mumble-1.2.19/lib/libcelt0.so.0.11.0
shrinking /nix/store/3l6xbvahb8m7yxz3w770z8mdxjlx6l2j-mumble-1.2.19/lib/libmumble.so.1.2.19
shrinking /nix/store/3l6xbvahb8m7yxz3w770z8mdxjlx6l2j-mumble-1.2.19/lib/liblink.so
shrinking /nix/store/3l6xbvahb8m7yxz3w770z8mdxjlx6l2j-mumble-1.2.19/bin/mumble
gzipping man pages under /nix/store/3l6xbvahb8m7yxz3w770z8mdxjlx6l2j-mumble-1.2.19/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3l6xbvahb8m7yxz3w770z8mdxjlx6l2j-mumble-1.2.19/lib  /nix/store/3l6xbvahb8m7yxz3w770z8mdxjlx6l2j-mumble-1.2.19/bin
patching script interpreter paths in /nix/store/3l6xbvahb8m7yxz3w770z8mdxjlx6l2j-mumble-1.2.19
checking for references to /build in /nix/store/3l6xbvahb8m7yxz3w770z8mdxjlx6l2j-mumble-1.2.19...
/nix/store/3l6xbvahb8m7yxz3w770z8mdxjlx6l2j-mumble-1.2.19
```

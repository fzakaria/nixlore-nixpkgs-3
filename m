From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glyr: enable darwin build
Date: Sat, 24 Mar 2018 19:11:45 +0000
Message-ID: <37738.c375917450@nixpkgs.nixlore.dev>
In-Reply-To: <37738@nixpkgs.nixlore.dev>
References: <37738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37738#issuecomment-375917450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37738&attempt_id=adb7327c-f346-46a6-b1cb-9bfd1e4cbeb8)

Attempted: glyr

Partial log (click to expand)
```
-- Installing: /nix/store/lwm30w1rv17y6pvygqfqk6sjl51xpzla-glyr-1.0.10/lib/libglyr.1.1.0.dylib
-- Installing: /nix/store/lwm30w1rv17y6pvygqfqk6sjl51xpzla-glyr-1.0.10/lib/libglyr.1.dylib
-- Installing: /nix/store/lwm30w1rv17y6pvygqfqk6sjl51xpzla-glyr-1.0.10/lib/libglyr.dylib
-- Installing: /nix/store/lwm30w1rv17y6pvygqfqk6sjl51xpzla-glyr-1.0.10/bin/glyrc
glibPreFixupPhase
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwm30w1rv17y6pvygqfqk6sjl51xpzla-glyr-1.0.10/lib  /nix/store/lwm30w1rv17y6pvygqfqk6sjl51xpzla-glyr-1.0.10/bin
patching script interpreter paths in /nix/store/lwm30w1rv17y6pvygqfqk6sjl51xpzla-glyr-1.0.10
/nix/store/lwm30w1rv17y6pvygqfqk6sjl51xpzla-glyr-1.0.10
```

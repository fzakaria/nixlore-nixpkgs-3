From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.65.0 -> 0.66.0
Date: Mon, 19 Feb 2018 09:42:01 +0000
Message-ID: <35154.c366635924@nixpkgs.nixlore.dev>
In-Reply-To: <35154@nixpkgs.nixlore.dev>
References: <35154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35154#issuecomment-366635924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35154&attempt_id=9849399a-83ed-4d56-8ff9-d67691118ed9)

Partial log (click to expand)
```
cp _build/src/flow.native bin/flow
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0d28zhicw9xg60xdj99fd2pimf3xhm1n-flow-0.66.0
shrinking /nix/store/0d28zhicw9xg60xdj99fd2pimf3xhm1n-flow-0.66.0/bin/flow
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0d28zhicw9xg60xdj99fd2pimf3xhm1n-flow-0.66.0/bin 
patching script interpreter paths in /nix/store/0d28zhicw9xg60xdj99fd2pimf3xhm1n-flow-0.66.0
checking for references to /tmp/nix-build-flow-0.66.0.drv-0 in /nix/store/0d28zhicw9xg60xdj99fd2pimf3xhm1n-flow-0.66.0...
/nix/store/0d28zhicw9xg60xdj99fd2pimf3xhm1n-flow-0.66.0
```

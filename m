From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altermime: fix build
Date: Mon, 19 Mar 2018 22:11:43 +0000
Message-ID: <37392.c374400173@nixpkgs.nixlore.dev>
In-Reply-To: <37392@nixpkgs.nixlore.dev>
References: <37392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37392#issuecomment-374400173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37392&attempt_id=7c01f2fd-67b4-4617-8c97-82fc65dd8744)

Attempted: altermime

Partial log (click to expand)
```
cp altermime /nix/store/k7zmflmrpl763400l2gcg2fwphp46vwq-altermime-0.3.11/bin
chmod a+rx /nix/store/k7zmflmrpl763400l2gcg2fwphp46vwq-altermime-0.3.11/bin/altermime
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k7zmflmrpl763400l2gcg2fwphp46vwq-altermime-0.3.11
shrinking /nix/store/k7zmflmrpl763400l2gcg2fwphp46vwq-altermime-0.3.11/bin/altermime
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k7zmflmrpl763400l2gcg2fwphp46vwq-altermime-0.3.11/bin
patching script interpreter paths in /nix/store/k7zmflmrpl763400l2gcg2fwphp46vwq-altermime-0.3.11
checking for references to /build in /nix/store/k7zmflmrpl763400l2gcg2fwphp46vwq-altermime-0.3.11...
/nix/store/k7zmflmrpl763400l2gcg2fwphp46vwq-altermime-0.3.11
```

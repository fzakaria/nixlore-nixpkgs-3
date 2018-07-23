From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flow: 0.76.0 -> 0.77.0
Date: Mon, 23 Jul 2018 14:01:26 +0000
Message-ID: <44010.c407068277@nixpkgs.nixlore.dev>
In-Reply-To: <44010@nixpkgs.nixlore.dev>
References: <44010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44010#issuecomment-407068277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44010&attempt_id=beb8fa64-db98-401a-b63a-90ec9d563842)

Attempted: flow

Partial log (click to expand)
```
cp _build/src/flow.native bin/flow
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sx0fac0a27hg4q4miqd1p7ggsh3pl780-flow-0.77.0
shrinking /nix/store/sx0fac0a27hg4q4miqd1p7ggsh3pl780-flow-0.77.0/bin/flow
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sx0fac0a27hg4q4miqd1p7ggsh3pl780-flow-0.77.0/bin
patching script interpreter paths in /nix/store/sx0fac0a27hg4q4miqd1p7ggsh3pl780-flow-0.77.0
checking for references to /build in /nix/store/sx0fac0a27hg4q4miqd1p7ggsh3pl780-flow-0.77.0...
/nix/store/sx0fac0a27hg4q4miqd1p7ggsh3pl780-flow-0.77.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow: 0.66.0 -> 0.68.0
Date: Tue, 27 Mar 2018 20:56:11 +0000
Message-ID: <37936.c376672525@nixpkgs.nixlore.dev>
In-Reply-To: <37936@nixpkgs.nixlore.dev>
References: <37936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37936#issuecomment-376672525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37936&attempt_id=ad457d01-8e54-4e93-9306-f426d54f4628)

Attempted: flow

Partial log (click to expand)
```
cp _build/src/flow.native bin/flow
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2v8x9kv5rjcbnq29wg3dk9bl5h6pi7ah-flow-0.68.0
shrinking /nix/store/2v8x9kv5rjcbnq29wg3dk9bl5h6pi7ah-flow-0.68.0/bin/flow
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2v8x9kv5rjcbnq29wg3dk9bl5h6pi7ah-flow-0.68.0/bin
patching script interpreter paths in /nix/store/2v8x9kv5rjcbnq29wg3dk9bl5h6pi7ah-flow-0.68.0
checking for references to /build in /nix/store/2v8x9kv5rjcbnq29wg3dk9bl5h6pi7ah-flow-0.68.0...
/nix/store/2v8x9kv5rjcbnq29wg3dk9bl5h6pi7ah-flow-0.68.0
```

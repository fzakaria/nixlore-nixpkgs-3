From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.79.0 -> 0.80.0
Date: Fri, 07 Sep 2018 06:21:35 +0000
Message-ID: <46287.c419335460@nixpkgs.nixlore.dev>
In-Reply-To: <46287@nixpkgs.nixlore.dev>
References: <46287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46287#issuecomment-419335460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46287&attempt_id=228c69c0-13ba-4c4b-80ca-70da5b95d4b6)

Attempted: flow

Partial log (click to expand)
```
cp _build/src/flow.native bin/flow
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6jm2byvlbrg26rmgcqpq96acw0whmn24-flow-0.80.0
shrinking /nix/store/6jm2byvlbrg26rmgcqpq96acw0whmn24-flow-0.80.0/bin/flow
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6jm2byvlbrg26rmgcqpq96acw0whmn24-flow-0.80.0/bin
patching script interpreter paths in /nix/store/6jm2byvlbrg26rmgcqpq96acw0whmn24-flow-0.80.0
checking for references to /build in /nix/store/6jm2byvlbrg26rmgcqpq96acw0whmn24-flow-0.80.0...
/nix/store/6jm2byvlbrg26rmgcqpq96acw0whmn24-flow-0.80.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale: 0.11.2 -> 1.0.3
Date: Mon, 17 Sep 2018 13:24:31 +0000
Message-ID: <46780.c422014413@nixpkgs.nixlore.dev>
In-Reply-To: <46780@nixpkgs.nixlore.dev>
References: <46780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46780#issuecomment-422014413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46780&attempt_id=b9ce35b3-fc1e-491f-b034-bf1bb3a073c9)

Attempted: vale

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5kwjx2xklm4ahfgrqacwh6l7g57jlmiy-vale-1.0.3-bin
shrinking /nix/store/5kwjx2xklm4ahfgrqacwh6l7g57jlmiy-vale-1.0.3-bin/bin/vale
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5kwjx2xklm4ahfgrqacwh6l7g57jlmiy-vale-1.0.3-bin/bin
patching script interpreter paths in /nix/store/5kwjx2xklm4ahfgrqacwh6l7g57jlmiy-vale-1.0.3-bin
checking for references to /build in /nix/store/5kwjx2xklm4ahfgrqacwh6l7g57jlmiy-vale-1.0.3-bin...
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/5kwjx2xklm4ahfgrqacwh6l7g57jlmiy-vale-1.0.3-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: Remove old version 1.8
Date: Thu, 22 Feb 2018 18:12:22 +0000
Message-ID: <35350.c367770412@nixpkgs.nixlore.dev>
In-Reply-To: <35350@nixpkgs.nixlore.dev>
References: <35350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35350#issuecomment-367770412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35350&attempt_id=7ed1bbdd-c674-45a0-b182-34d98e894688)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x65nnf9bzv8lmia0sh6arg79bipsabwr-cockroach-1.1.5-bin
shrinking /nix/store/x65nnf9bzv8lmia0sh6arg79bipsabwr-cockroach-1.1.5-bin/bin/cockroach
gzipping man pages under /nix/store/x65nnf9bzv8lmia0sh6arg79bipsabwr-cockroach-1.1.5-bin/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x65nnf9bzv8lmia0sh6arg79bipsabwr-cockroach-1.1.5-bin/bin 
patching script interpreter paths in /nix/store/x65nnf9bzv8lmia0sh6arg79bipsabwr-cockroach-1.1.5-bin
checking for references to /tmp/nix-build-cockroach-1.1.5.drv-0 in /nix/store/x65nnf9bzv8lmia0sh6arg79bipsabwr-cockroach-1.1.5-bin...
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
/nix/store/x65nnf9bzv8lmia0sh6arg79bipsabwr-cockroach-1.1.5-bin
/nix/store/p0a1pdgrdhmyrsm8rr0gxdv74ip01zq3-perkeep-20170505
```

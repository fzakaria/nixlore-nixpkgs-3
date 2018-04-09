From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 09 Apr 2018 04:06:00 +0000
Message-ID: <38624.c379624458@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-379624458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38624&attempt_id=0d80845e-0db1-4a7f-92e2-cb43d91d2e05)

Attempted: antlr, gdb, lldb, pbzx, xcbuild

Partial log (click to expand)
```
shrinking /nix/store/rxgb0ci2f86sz0ymvx9572k84vwnjkf9-pbzx-1.0.2/bin/pbzx
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rxgb0ci2f86sz0ymvx9572k84vwnjkf9-pbzx-1.0.2/bin
patching script interpreter paths in /nix/store/rxgb0ci2f86sz0ymvx9572k84vwnjkf9-pbzx-1.0.2
checking for references to /build in /nix/store/rxgb0ci2f86sz0ymvx9572k84vwnjkf9-pbzx-1.0.2...
/nix/store/fm1dhr4l0114hlh2izsw71d5r4bvinbc-antlr-2.7.7
/nix/store/4pfpq8k5rfh0ylhr4v0dfqjasyl1kwjb-gdb-8.1
/nix/store/640cc5nngpnb9p90vni74cd6wvc86j90-lldb-5.0.1
/nix/store/rxgb0ci2f86sz0ymvx9572k84vwnjkf9-pbzx-1.0.2
/nix/store/b0rmdvjiknmf2bqr525w9892zpirvn4k-xcbuild-wrapper-0.1.2-pre
```

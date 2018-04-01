From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.4 -> 3.3.5
Date: Sun, 01 Apr 2018 01:46:00 +0000
Message-ID: <38274.c377736534@nixpkgs.nixlore.dev>
In-Reply-To: <38274@nixpkgs.nixlore.dev>
References: <38274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38274#issuecomment-377736534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38274&attempt_id=7e2f24fc-3a8e-40fd-a897-a717302df8b6)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/q4bysqkv943yxr5bbyg5ph26py192q04-arangodb-3.3.5/bin/arangobench
shrinking /nix/store/q4bysqkv943yxr5bbyg5ph26py192q04-arangodb-3.3.5/bin/arangoimp
shrinking /nix/store/q4bysqkv943yxr5bbyg5ph26py192q04-arangodb-3.3.5/sbin/arangod
gzipping man pages under /nix/store/q4bysqkv943yxr5bbyg5ph26py192q04-arangodb-3.3.5/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q4bysqkv943yxr5bbyg5ph26py192q04-arangodb-3.3.5/bin  /nix/store/q4bysqkv943yxr5bbyg5ph26py192q04-arangodb-3.3.5/sbin
patching script interpreter paths in /nix/store/q4bysqkv943yxr5bbyg5ph26py192q04-arangodb-3.3.5
checking for references to /tmp/nix-build-arangodb-3.3.5.drv-0 in /nix/store/q4bysqkv943yxr5bbyg5ph26py192q04-arangodb-3.3.5...
moving /nix/store/q4bysqkv943yxr5bbyg5ph26py192q04-arangodb-3.3.5/sbin/* to /nix/store/q4bysqkv943yxr5bbyg5ph26py192q04-arangodb-3.3.5/bin
/nix/store/q4bysqkv943yxr5bbyg5ph26py192q04-arangodb-3.3.5
```

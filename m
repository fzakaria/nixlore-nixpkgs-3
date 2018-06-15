From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.9 -> 3.3.10
Date: Fri, 15 Jun 2018 00:35:50 +0000
Message-ID: <42057.c397479082@nixpkgs.nixlore.dev>
In-Reply-To: <42057@nixpkgs.nixlore.dev>
References: <42057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42057#issuecomment-397479082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42057&attempt_id=d9ea4f56-16f7-4a57-8022-225c7e8c8d3f)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/9i0pvnfczgai7mppvss9ilrphrs1dqd0-arangodb-3.3.10/bin/arangoexport
shrinking /nix/store/9i0pvnfczgai7mppvss9ilrphrs1dqd0-arangodb-3.3.10/bin/arangodump
shrinking /nix/store/9i0pvnfczgai7mppvss9ilrphrs1dqd0-arangodb-3.3.10/bin/arangobench
gzipping man pages under /nix/store/9i0pvnfczgai7mppvss9ilrphrs1dqd0-arangodb-3.3.10/share/man/
strip is /nix/store/3c42aixy417vmgs0h5yl5806zx81qz8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9i0pvnfczgai7mppvss9ilrphrs1dqd0-arangodb-3.3.10/bin  /nix/store/9i0pvnfczgai7mppvss9ilrphrs1dqd0-arangodb-3.3.10/sbin
patching script interpreter paths in /nix/store/9i0pvnfczgai7mppvss9ilrphrs1dqd0-arangodb-3.3.10
checking for references to /build in /nix/store/9i0pvnfczgai7mppvss9ilrphrs1dqd0-arangodb-3.3.10...
moving /nix/store/9i0pvnfczgai7mppvss9ilrphrs1dqd0-arangodb-3.3.10/sbin/* to /nix/store/9i0pvnfczgai7mppvss9ilrphrs1dqd0-arangodb-3.3.10/bin
/nix/store/9i0pvnfczgai7mppvss9ilrphrs1dqd0-arangodb-3.3.10
```

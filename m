From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamarin-prover: Fix compile issues
Date: Mon, 07 May 2018 12:45:28 +0000
Message-ID: <40113.c387053047@nixpkgs.nixlore.dev>
In-Reply-To: <40113@nixpkgs.nixlore.dev>
References: <40113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40113#issuecomment-387053047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40113&attempt_id=660a37f2-df5c-4963-80d4-e41391626fdb)

Attempted: tamarin-prover

Partial log (click to expand)
```
installing
Installing executable tamarin-prover in /nix/store/35frawdcyc50qg46b8f4r6avraf9pj9c-tamarin-prover-1.3.1/bin
Warning: The directory
/nix/store/35frawdcyc50qg46b8f4r6avraf9pj9c-tamarin-prover-1.3.1/bin is not in
the system search path.
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/35frawdcyc50qg46b8f4r6avraf9pj9c-tamarin-prover-1.3.1/lib  /nix/store/35frawdcyc50qg46b8f4r6avraf9pj9c-tamarin-prover-1.3.1/bin
patching script interpreter paths in /nix/store/35frawdcyc50qg46b8f4r6avraf9pj9c-tamarin-prover-1.3.1
/nix/store/35frawdcyc50qg46b8f4r6avraf9pj9c-tamarin-prover-1.3.1
```

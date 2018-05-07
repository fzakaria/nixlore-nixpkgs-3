From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamarin-prover: Fix compile issues
Date: Mon, 07 May 2018 12:40:26 +0000
Message-ID: <40113.c387051857@nixpkgs.nixlore.dev>
In-Reply-To: <40113@nixpkgs.nixlore.dev>
References: <40113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40113#issuecomment-387051857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40113&attempt_id=99c6d05f-4983-479b-9af8-2c277da06eed)

Attempted: tamarin-prover

Partial log (click to expand)
```
/nix/store/arfvnwrrada8n2yprmcp9z2w231v0pyg-tamarin-prover-1.3.1/bin is not in
the system search path.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/arfvnwrrada8n2yprmcp9z2w231v0pyg-tamarin-prover-1.3.1
shrinking /nix/store/arfvnwrrada8n2yprmcp9z2w231v0pyg-tamarin-prover-1.3.1/bin/.tamarin-prover-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/arfvnwrrada8n2yprmcp9z2w231v0pyg-tamarin-prover-1.3.1/bin
patching script interpreter paths in /nix/store/arfvnwrrada8n2yprmcp9z2w231v0pyg-tamarin-prover-1.3.1
checking for references to /build in /nix/store/arfvnwrrada8n2yprmcp9z2w231v0pyg-tamarin-prover-1.3.1...
/nix/store/arfvnwrrada8n2yprmcp9z2w231v0pyg-tamarin-prover-1.3.1
```

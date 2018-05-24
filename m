From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.28.1 -> 0.30.0
Date: Thu, 24 May 2018 17:25:06 +0000
Message-ID: <41036.c391794810@nixpkgs.nixlore.dev>
In-Reply-To: <41036@nixpkgs.nixlore.dev>
References: <41036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41036#issuecomment-391794810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41036&attempt_id=9e6c7cba-afd2-451c-aafd-b753ccdab34a)

Attempted: matrix-synapse

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rkrwj1v0qr62kl5phycdkbdahvpp692d-matrix-synapse-0.30.0/lib  /nix/store/rkrwj1v0qr62kl5phycdkbdahvpp692d-matrix-synapse-0.30.0/bin
patching script interpreter paths in /nix/store/rkrwj1v0qr62kl5phycdkbdahvpp692d-matrix-synapse-0.30.0
checking for references to /build in /nix/store/rkrwj1v0qr62kl5phycdkbdahvpp692d-matrix-synapse-0.30.0...
wrapping `/nix/store/rkrwj1v0qr62kl5phycdkbdahvpp692d-matrix-synapse-0.30.0/bin/synapse_port_db'...
wrapping `/nix/store/rkrwj1v0qr62kl5phycdkbdahvpp692d-matrix-synapse-0.30.0/bin/register_new_matrix_user'...
wrapping `/nix/store/rkrwj1v0qr62kl5phycdkbdahvpp692d-matrix-synapse-0.30.0/bin/synctl'...
wrapping `/nix/store/rkrwj1v0qr62kl5phycdkbdahvpp692d-matrix-synapse-0.30.0/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/rkrwj1v0qr62kl5phycdkbdahvpp692d-matrix-synapse-0.30.0/bin/hash_password'...
wrapping `/nix/store/rkrwj1v0qr62kl5phycdkbdahvpp692d-matrix-synapse-0.30.0/bin/homeserver'...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: matrix-synapse: 0.28.1 -> 0.30.0
Date: Fri, 25 May 2018 10:08:03 +0000
Message-ID: <41075.c392006783@nixpkgs.nixlore.dev>
In-Reply-To: <41075@nixpkgs.nixlore.dev>
References: <41075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41075#issuecomment-392006783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41075&attempt_id=98ade957-9621-4c62-a40e-adc5b6481ca3)

Attempted: matrix-synapse

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dis5zancz3yj0vfw3al4lp799l6j1jpb-matrix-synapse-0.30.0/lib  /nix/store/dis5zancz3yj0vfw3al4lp799l6j1jpb-matrix-synapse-0.30.0/bin
patching script interpreter paths in /nix/store/dis5zancz3yj0vfw3al4lp799l6j1jpb-matrix-synapse-0.30.0
checking for references to /build in /nix/store/dis5zancz3yj0vfw3al4lp799l6j1jpb-matrix-synapse-0.30.0...
wrapping `/nix/store/dis5zancz3yj0vfw3al4lp799l6j1jpb-matrix-synapse-0.30.0/bin/synapse_port_db'...
wrapping `/nix/store/dis5zancz3yj0vfw3al4lp799l6j1jpb-matrix-synapse-0.30.0/bin/register_new_matrix_user'...
wrapping `/nix/store/dis5zancz3yj0vfw3al4lp799l6j1jpb-matrix-synapse-0.30.0/bin/synctl'...
wrapping `/nix/store/dis5zancz3yj0vfw3al4lp799l6j1jpb-matrix-synapse-0.30.0/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/dis5zancz3yj0vfw3al4lp799l6j1jpb-matrix-synapse-0.30.0/bin/hash_password'...
wrapping `/nix/store/dis5zancz3yj0vfw3al4lp799l6j1jpb-matrix-synapse-0.30.0/bin/homeserver'...
```

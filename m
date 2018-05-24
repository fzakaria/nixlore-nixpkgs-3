From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.28.1 -> 0.30.0
Date: Thu, 24 May 2018 17:25:11 +0000
Message-ID: <41036.c391794830@nixpkgs.nixlore.dev>
In-Reply-To: <41036@nixpkgs.nixlore.dev>
References: <41036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41036#issuecomment-391794830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41036&attempt_id=528f938b-f1ba-4210-b8b5-d30010d3f308)

Attempted: matrix-synapse

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/c8vgn3kcfc6wwkw19ivkdjchyk8mvly1-matrix-synapse-0.30.0/lib  /nix/store/c8vgn3kcfc6wwkw19ivkdjchyk8mvly1-matrix-synapse-0.30.0/bin
patching script interpreter paths in /nix/store/c8vgn3kcfc6wwkw19ivkdjchyk8mvly1-matrix-synapse-0.30.0
checking for references to /build in /nix/store/c8vgn3kcfc6wwkw19ivkdjchyk8mvly1-matrix-synapse-0.30.0...
wrapping `/nix/store/c8vgn3kcfc6wwkw19ivkdjchyk8mvly1-matrix-synapse-0.30.0/bin/hash_password'...
wrapping `/nix/store/c8vgn3kcfc6wwkw19ivkdjchyk8mvly1-matrix-synapse-0.30.0/bin/homeserver'...
wrapping `/nix/store/c8vgn3kcfc6wwkw19ivkdjchyk8mvly1-matrix-synapse-0.30.0/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/c8vgn3kcfc6wwkw19ivkdjchyk8mvly1-matrix-synapse-0.30.0/bin/register_new_matrix_user'...
wrapping `/nix/store/c8vgn3kcfc6wwkw19ivkdjchyk8mvly1-matrix-synapse-0.30.0/bin/synapse_port_db'...
wrapping `/nix/store/c8vgn3kcfc6wwkw19ivkdjchyk8mvly1-matrix-synapse-0.30.0/bin/synctl'...
/nix/store/c8vgn3kcfc6wwkw19ivkdjchyk8mvly1-matrix-synapse-0.30.0
```

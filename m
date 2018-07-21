From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.31.2 -> 0.33.0
Date: Sat, 21 Jul 2018 13:14:12 +0000
Message-ID: <43888.c406795992@nixpkgs.nixlore.dev>
In-Reply-To: <43888@nixpkgs.nixlore.dev>
References: <43888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43888#issuecomment-406795992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43888&attempt_id=53a4c60d-b324-4064-ad23-53da56215512)

Attempted: matrix-synapse

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/b6m35nn05gd98bwpxj3j9xb4jwpjspqs-matrix-synapse-0.33.0/lib  /nix/store/b6m35nn05gd98bwpxj3j9xb4jwpjspqs-matrix-synapse-0.33.0/bin
patching script interpreter paths in /nix/store/b6m35nn05gd98bwpxj3j9xb4jwpjspqs-matrix-synapse-0.33.0
checking for references to /build in /nix/store/b6m35nn05gd98bwpxj3j9xb4jwpjspqs-matrix-synapse-0.33.0...
wrapping `/nix/store/b6m35nn05gd98bwpxj3j9xb4jwpjspqs-matrix-synapse-0.33.0/bin/hash_password'...
wrapping `/nix/store/b6m35nn05gd98bwpxj3j9xb4jwpjspqs-matrix-synapse-0.33.0/bin/homeserver'...
wrapping `/nix/store/b6m35nn05gd98bwpxj3j9xb4jwpjspqs-matrix-synapse-0.33.0/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/b6m35nn05gd98bwpxj3j9xb4jwpjspqs-matrix-synapse-0.33.0/bin/register_new_matrix_user'...
wrapping `/nix/store/b6m35nn05gd98bwpxj3j9xb4jwpjspqs-matrix-synapse-0.33.0/bin/synapse_port_db'...
wrapping `/nix/store/b6m35nn05gd98bwpxj3j9xb4jwpjspqs-matrix-synapse-0.33.0/bin/synctl'...
/nix/store/b6m35nn05gd98bwpxj3j9xb4jwpjspqs-matrix-synapse-0.33.0
```

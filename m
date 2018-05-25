From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: matrix-synapse: 0.28.1 -> 0.30.0
Date: Fri, 25 May 2018 09:57:10 +0000
Message-ID: <41075.c392004089@nixpkgs.nixlore.dev>
In-Reply-To: <41075@nixpkgs.nixlore.dev>
References: <41075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41075#issuecomment-392004089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41075&attempt_id=52eb6c8c-9178-416d-85e3-7b473a23b51f)

Attempted: matrix-synapse

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/0ndccjh941z4fxgq0syvmrwzpfzfky4v-matrix-synapse-0.30.0/lib  /nix/store/0ndccjh941z4fxgq0syvmrwzpfzfky4v-matrix-synapse-0.30.0/bin
patching script interpreter paths in /nix/store/0ndccjh941z4fxgq0syvmrwzpfzfky4v-matrix-synapse-0.30.0
checking for references to /build in /nix/store/0ndccjh941z4fxgq0syvmrwzpfzfky4v-matrix-synapse-0.30.0...
wrapping `/nix/store/0ndccjh941z4fxgq0syvmrwzpfzfky4v-matrix-synapse-0.30.0/bin/hash_password'...
wrapping `/nix/store/0ndccjh941z4fxgq0syvmrwzpfzfky4v-matrix-synapse-0.30.0/bin/homeserver'...
wrapping `/nix/store/0ndccjh941z4fxgq0syvmrwzpfzfky4v-matrix-synapse-0.30.0/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/0ndccjh941z4fxgq0syvmrwzpfzfky4v-matrix-synapse-0.30.0/bin/register_new_matrix_user'...
wrapping `/nix/store/0ndccjh941z4fxgq0syvmrwzpfzfky4v-matrix-synapse-0.30.0/bin/synapse_port_db'...
wrapping `/nix/store/0ndccjh941z4fxgq0syvmrwzpfzfky4v-matrix-synapse-0.30.0/bin/synctl'...
/nix/store/0ndccjh941z4fxgq0syvmrwzpfzfky4v-matrix-synapse-0.30.0
```

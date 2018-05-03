From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] matrix-synapse: 0.26.1 -> 0.28.1 (security update)
Date: Thu, 03 May 2018 22:34:22 +0000
Message-ID: <39948.c386457177@nixpkgs.nixlore.dev>
In-Reply-To: <39948@nixpkgs.nixlore.dev>
References: <39948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39948#issuecomment-386457177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39948&attempt_id=3c553d97-2e77-4d32-861a-50cf4677d9f0)

Attempted: matrix-synapse

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/xibmmqnxq5f53bpqnrwlvsx4ilijmcki-matrix-synapse-0.28.1/lib  /nix/store/xibmmqnxq5f53bpqnrwlvsx4ilijmcki-matrix-synapse-0.28.1/bin
patching script interpreter paths in /nix/store/xibmmqnxq5f53bpqnrwlvsx4ilijmcki-matrix-synapse-0.28.1
checking for references to /build in /nix/store/xibmmqnxq5f53bpqnrwlvsx4ilijmcki-matrix-synapse-0.28.1...
wrapping `/nix/store/xibmmqnxq5f53bpqnrwlvsx4ilijmcki-matrix-synapse-0.28.1/bin/hash_password'...
wrapping `/nix/store/xibmmqnxq5f53bpqnrwlvsx4ilijmcki-matrix-synapse-0.28.1/bin/homeserver'...
wrapping `/nix/store/xibmmqnxq5f53bpqnrwlvsx4ilijmcki-matrix-synapse-0.28.1/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/xibmmqnxq5f53bpqnrwlvsx4ilijmcki-matrix-synapse-0.28.1/bin/register_new_matrix_user'...
wrapping `/nix/store/xibmmqnxq5f53bpqnrwlvsx4ilijmcki-matrix-synapse-0.28.1/bin/synapse_port_db'...
wrapping `/nix/store/xibmmqnxq5f53bpqnrwlvsx4ilijmcki-matrix-synapse-0.28.1/bin/synctl'...
/nix/store/xibmmqnxq5f53bpqnrwlvsx4ilijmcki-matrix-synapse-0.28.1
```

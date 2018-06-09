From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.30.0 -> 0.31.1
Date: Sat, 09 Jun 2018 09:34:26 +0000
Message-ID: <41728.c395955122@nixpkgs.nixlore.dev>
In-Reply-To: <41728@nixpkgs.nixlore.dev>
References: <41728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41728#issuecomment-395955122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41728&attempt_id=7db4f437-d0a9-48e1-9304-0a696a8a71fe)

Attempted: matrix-synapse

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/93ivagi2xjq8b8ny78qz4fk20y8dwnbf-matrix-synapse-0.31.1/lib  /nix/store/93ivagi2xjq8b8ny78qz4fk20y8dwnbf-matrix-synapse-0.31.1/bin
patching script interpreter paths in /nix/store/93ivagi2xjq8b8ny78qz4fk20y8dwnbf-matrix-synapse-0.31.1
checking for references to /build in /nix/store/93ivagi2xjq8b8ny78qz4fk20y8dwnbf-matrix-synapse-0.31.1...
wrapping `/nix/store/93ivagi2xjq8b8ny78qz4fk20y8dwnbf-matrix-synapse-0.31.1/bin/register_new_matrix_user'...
wrapping `/nix/store/93ivagi2xjq8b8ny78qz4fk20y8dwnbf-matrix-synapse-0.31.1/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/93ivagi2xjq8b8ny78qz4fk20y8dwnbf-matrix-synapse-0.31.1/bin/hash_password'...
wrapping `/nix/store/93ivagi2xjq8b8ny78qz4fk20y8dwnbf-matrix-synapse-0.31.1/bin/synapse_port_db'...
wrapping `/nix/store/93ivagi2xjq8b8ny78qz4fk20y8dwnbf-matrix-synapse-0.31.1/bin/homeserver'...
wrapping `/nix/store/93ivagi2xjq8b8ny78qz4fk20y8dwnbf-matrix-synapse-0.31.1/bin/synctl'...
```

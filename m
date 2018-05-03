From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.27.4 -> 0.28.1
Date: Thu, 03 May 2018 21:26:45 +0000
Message-ID: <39922.c386441801@nixpkgs.nixlore.dev>
In-Reply-To: <39922@nixpkgs.nixlore.dev>
References: <39922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39922#issuecomment-386441801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39922&attempt_id=7b1d7294-dc04-49ca-b677-7110e11ddc8e)

Attempted: matrix-synapse

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/w15hqrvljmwlz2zh5wwg5ra7gnqmmsvv-matrix-synapse-0.28.1/lib  /nix/store/w15hqrvljmwlz2zh5wwg5ra7gnqmmsvv-matrix-synapse-0.28.1/bin
patching script interpreter paths in /nix/store/w15hqrvljmwlz2zh5wwg5ra7gnqmmsvv-matrix-synapse-0.28.1
checking for references to /build in /nix/store/w15hqrvljmwlz2zh5wwg5ra7gnqmmsvv-matrix-synapse-0.28.1...
wrapping `/nix/store/w15hqrvljmwlz2zh5wwg5ra7gnqmmsvv-matrix-synapse-0.28.1/bin/hash_password'...
wrapping `/nix/store/w15hqrvljmwlz2zh5wwg5ra7gnqmmsvv-matrix-synapse-0.28.1/bin/homeserver'...
wrapping `/nix/store/w15hqrvljmwlz2zh5wwg5ra7gnqmmsvv-matrix-synapse-0.28.1/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/w15hqrvljmwlz2zh5wwg5ra7gnqmmsvv-matrix-synapse-0.28.1/bin/register_new_matrix_user'...
wrapping `/nix/store/w15hqrvljmwlz2zh5wwg5ra7gnqmmsvv-matrix-synapse-0.28.1/bin/synapse_port_db'...
wrapping `/nix/store/w15hqrvljmwlz2zh5wwg5ra7gnqmmsvv-matrix-synapse-0.28.1/bin/synctl'...
/nix/store/w15hqrvljmwlz2zh5wwg5ra7gnqmmsvv-matrix-synapse-0.28.1
```

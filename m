From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.31.2 -> 0.33.0
Date: Sat, 21 Jul 2018 13:13:32 +0000
Message-ID: <43888.c406795966@nixpkgs.nixlore.dev>
In-Reply-To: <43888@nixpkgs.nixlore.dev>
References: <43888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43888#issuecomment-406795966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43888&attempt_id=75b88cb0-08c6-42de-874e-f3873fd6bb9d)

Attempted: matrix-synapse

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/430klgp4m1xvv2w992g2qgfq7017xhdc-matrix-synapse-0.33.0/lib  /nix/store/430klgp4m1xvv2w992g2qgfq7017xhdc-matrix-synapse-0.33.0/bin
patching script interpreter paths in /nix/store/430klgp4m1xvv2w992g2qgfq7017xhdc-matrix-synapse-0.33.0
checking for references to /build in /nix/store/430klgp4m1xvv2w992g2qgfq7017xhdc-matrix-synapse-0.33.0...
wrapping `/nix/store/430klgp4m1xvv2w992g2qgfq7017xhdc-matrix-synapse-0.33.0/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/430klgp4m1xvv2w992g2qgfq7017xhdc-matrix-synapse-0.33.0/bin/synapse_port_db'...
wrapping `/nix/store/430klgp4m1xvv2w992g2qgfq7017xhdc-matrix-synapse-0.33.0/bin/hash_password'...
wrapping `/nix/store/430klgp4m1xvv2w992g2qgfq7017xhdc-matrix-synapse-0.33.0/bin/synctl'...
wrapping `/nix/store/430klgp4m1xvv2w992g2qgfq7017xhdc-matrix-synapse-0.33.0/bin/register_new_matrix_user'...
wrapping `/nix/store/430klgp4m1xvv2w992g2qgfq7017xhdc-matrix-synapse-0.33.0/bin/homeserver'...
/nix/store/430klgp4m1xvv2w992g2qgfq7017xhdc-matrix-synapse-0.33.0
```

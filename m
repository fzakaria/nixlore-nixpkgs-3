From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.3.1 -> 0.33.5
Date: Mon, 24 Sep 2018 15:50:33 +0000
Message-ID: <47273.c424024765@nixpkgs.nixlore.dev>
In-Reply-To: <47273@nixpkgs.nixlore.dev>
References: <47273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47273#issuecomment-424024765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47273&attempt_id=e0593ed2-a86d-4e4f-b0e3-10937c20a4c8)

Attempted: matrix-synapse

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vn4z6d4gpf0war82yax1x9dzqb5qpv6k-matrix-synapse-0.33.5/lib  /nix/store/vn4z6d4gpf0war82yax1x9dzqb5qpv6k-matrix-synapse-0.33.5/bin
patching script interpreter paths in /nix/store/vn4z6d4gpf0war82yax1x9dzqb5qpv6k-matrix-synapse-0.33.5
checking for references to /build in /nix/store/vn4z6d4gpf0war82yax1x9dzqb5qpv6k-matrix-synapse-0.33.5...
wrapping `/nix/store/vn4z6d4gpf0war82yax1x9dzqb5qpv6k-matrix-synapse-0.33.5/bin/hash_password'...
wrapping `/nix/store/vn4z6d4gpf0war82yax1x9dzqb5qpv6k-matrix-synapse-0.33.5/bin/homeserver'...
wrapping `/nix/store/vn4z6d4gpf0war82yax1x9dzqb5qpv6k-matrix-synapse-0.33.5/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/vn4z6d4gpf0war82yax1x9dzqb5qpv6k-matrix-synapse-0.33.5/bin/register_new_matrix_user'...
wrapping `/nix/store/vn4z6d4gpf0war82yax1x9dzqb5qpv6k-matrix-synapse-0.33.5/bin/synapse_port_db'...
wrapping `/nix/store/vn4z6d4gpf0war82yax1x9dzqb5qpv6k-matrix-synapse-0.33.5/bin/synctl'...
/nix/store/vn4z6d4gpf0war82yax1x9dzqb5qpv6k-matrix-synapse-0.33.5
```

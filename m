From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: fix pynacl dependency
Date: Mon, 19 Feb 2018 15:10:47 +0000
Message-ID: <35179.c366721063@nixpkgs.nixlore.dev>
In-Reply-To: <35179@nixpkgs.nixlore.dev>
References: <35179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35179#issuecomment-366721063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35179&attempt_id=8a3e839d-0d04-410a-9d3a-ef18867a8ca2)

Partial log (click to expand)
```
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gwfc67ishkjxm9g6vz5xckp3hm5r4s4q-matrix-synapse-0.26.0/lib  /nix/store/gwfc67ishkjxm9g6vz5xckp3hm5r4s4q-matrix-synapse-0.26.0/bin
patching script interpreter paths in /nix/store/gwfc67ishkjxm9g6vz5xckp3hm5r4s4q-matrix-synapse-0.26.0
checking for references to /build in /nix/store/gwfc67ishkjxm9g6vz5xckp3hm5r4s4q-matrix-synapse-0.26.0...
wrapping `/nix/store/gwfc67ishkjxm9g6vz5xckp3hm5r4s4q-matrix-synapse-0.26.0/bin/hash_password'...
wrapping `/nix/store/gwfc67ishkjxm9g6vz5xckp3hm5r4s4q-matrix-synapse-0.26.0/bin/homeserver'...
wrapping `/nix/store/gwfc67ishkjxm9g6vz5xckp3hm5r4s4q-matrix-synapse-0.26.0/bin/register_new_matrix_user'...
wrapping `/nix/store/gwfc67ishkjxm9g6vz5xckp3hm5r4s4q-matrix-synapse-0.26.0/bin/synapse_port_db'...
wrapping `/nix/store/gwfc67ishkjxm9g6vz5xckp3hm5r4s4q-matrix-synapse-0.26.0/bin/synctl'...
/nix/store/gwfc67ishkjxm9g6vz5xckp3hm5r4s4q-matrix-synapse-0.26.0
```

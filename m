From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (WIP) matrix-synapse: 0.31.2 -> 0.33.0
Date: Sat, 21 Jul 2018 13:43:50 +0000
Message-ID: <43889.c406797615@nixpkgs.nixlore.dev>
In-Reply-To: <43889@nixpkgs.nixlore.dev>
References: <43889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43889#issuecomment-406797615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43889&attempt_id=973d53d6-91fe-4cd9-8e2a-1abcf1bbb5b4)

Attempted: matrix-synapse

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/np920j4kfsgrrs6cmlnm5bv2fqjgrliv-matrix-synapse-0.33.0/lib  /nix/store/np920j4kfsgrrs6cmlnm5bv2fqjgrliv-matrix-synapse-0.33.0/bin
patching script interpreter paths in /nix/store/np920j4kfsgrrs6cmlnm5bv2fqjgrliv-matrix-synapse-0.33.0
checking for references to /build in /nix/store/np920j4kfsgrrs6cmlnm5bv2fqjgrliv-matrix-synapse-0.33.0...
wrapping `/nix/store/np920j4kfsgrrs6cmlnm5bv2fqjgrliv-matrix-synapse-0.33.0/bin/hash_password'...
wrapping `/nix/store/np920j4kfsgrrs6cmlnm5bv2fqjgrliv-matrix-synapse-0.33.0/bin/homeserver'...
wrapping `/nix/store/np920j4kfsgrrs6cmlnm5bv2fqjgrliv-matrix-synapse-0.33.0/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/np920j4kfsgrrs6cmlnm5bv2fqjgrliv-matrix-synapse-0.33.0/bin/register_new_matrix_user'...
wrapping `/nix/store/np920j4kfsgrrs6cmlnm5bv2fqjgrliv-matrix-synapse-0.33.0/bin/synapse_port_db'...
wrapping `/nix/store/np920j4kfsgrrs6cmlnm5bv2fqjgrliv-matrix-synapse-0.33.0/bin/synctl'...
/nix/store/np920j4kfsgrrs6cmlnm5bv2fqjgrliv-matrix-synapse-0.33.0
```

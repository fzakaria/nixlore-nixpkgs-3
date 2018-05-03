From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] matrix-synapse: 0.26.1 -> 0.28.1 (security update)
Date: Thu, 03 May 2018 22:32:54 +0000
Message-ID: <39948.c386456897@nixpkgs.nixlore.dev>
In-Reply-To: <39948@nixpkgs.nixlore.dev>
References: <39948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39948#issuecomment-386456897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39948&attempt_id=fe642094-5e2d-46ef-b627-a78fb28f74e8)

Attempted: matrix-synapse

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/05bn3srmp065925yziq6y9w2hmgg5mbd-matrix-synapse-0.28.1/lib  /nix/store/05bn3srmp065925yziq6y9w2hmgg5mbd-matrix-synapse-0.28.1/bin
patching script interpreter paths in /nix/store/05bn3srmp065925yziq6y9w2hmgg5mbd-matrix-synapse-0.28.1
checking for references to /build in /nix/store/05bn3srmp065925yziq6y9w2hmgg5mbd-matrix-synapse-0.28.1...
wrapping `/nix/store/05bn3srmp065925yziq6y9w2hmgg5mbd-matrix-synapse-0.28.1/bin/register_new_matrix_user'...
wrapping `/nix/store/05bn3srmp065925yziq6y9w2hmgg5mbd-matrix-synapse-0.28.1/bin/synapse_port_db'...
wrapping `/nix/store/05bn3srmp065925yziq6y9w2hmgg5mbd-matrix-synapse-0.28.1/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/05bn3srmp065925yziq6y9w2hmgg5mbd-matrix-synapse-0.28.1/bin/hash_password'...
wrapping `/nix/store/05bn3srmp065925yziq6y9w2hmgg5mbd-matrix-synapse-0.28.1/bin/synctl'...
wrapping `/nix/store/05bn3srmp065925yziq6y9w2hmgg5mbd-matrix-synapse-0.28.1/bin/homeserver'...
```

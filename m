From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: prepare for python3 switch
Date: Wed, 07 Nov 2018 08:37:57 +0000
Message-ID: <49858.c436546248@nixpkgs.nixlore.dev>
In-Reply-To: <49858@nixpkgs.nixlore.dev>
References: <49858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49858#issuecomment-436546248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49858&attempt_id=6a26f805-d6f6-4466-84eb-c0b2e0acc762)

Attempted: matrix-synapse

Partial log (click to expand)
```
wrapping `/nix/store/b7p5j0appl83kp0cpkr9r7rc4da77liy-matrix-synapse-0.33.8/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/b7p5j0appl83kp0cpkr9r7rc4da77liy-matrix-synapse-0.33.8/bin/register_new_matrix_user'...
wrapping `/nix/store/b7p5j0appl83kp0cpkr9r7rc4da77liy-matrix-synapse-0.33.8/bin/hash_password'...
wrapping `/nix/store/b7p5j0appl83kp0cpkr9r7rc4da77liy-matrix-synapse-0.33.8/bin/synapse_port_db'...
running install tests

-------------------------------------------------------------------------------

PASSED
pytestcachePhase
```

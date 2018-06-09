From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.30.0 -> 0.31.1
Date: Sat, 09 Jun 2018 09:35:23 +0000
Message-ID: <41728.c395955174@nixpkgs.nixlore.dev>
In-Reply-To: <41728@nixpkgs.nixlore.dev>
References: <41728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41728#issuecomment-395955174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41728&attempt_id=61355451-c32d-4a4a-8beb-44eaf68ffb90)

Attempted: matrix-synapse

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/nmkf70clqi4cnwqcc74ksyb62s1jigm5-matrix-synapse-0.31.1/lib  /nix/store/nmkf70clqi4cnwqcc74ksyb62s1jigm5-matrix-synapse-0.31.1/bin
patching script interpreter paths in /nix/store/nmkf70clqi4cnwqcc74ksyb62s1jigm5-matrix-synapse-0.31.1
checking for references to /build in /nix/store/nmkf70clqi4cnwqcc74ksyb62s1jigm5-matrix-synapse-0.31.1...
wrapping `/nix/store/nmkf70clqi4cnwqcc74ksyb62s1jigm5-matrix-synapse-0.31.1/bin/hash_password'...
wrapping `/nix/store/nmkf70clqi4cnwqcc74ksyb62s1jigm5-matrix-synapse-0.31.1/bin/homeserver'...
wrapping `/nix/store/nmkf70clqi4cnwqcc74ksyb62s1jigm5-matrix-synapse-0.31.1/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/nmkf70clqi4cnwqcc74ksyb62s1jigm5-matrix-synapse-0.31.1/bin/register_new_matrix_user'...
wrapping `/nix/store/nmkf70clqi4cnwqcc74ksyb62s1jigm5-matrix-synapse-0.31.1/bin/synapse_port_db'...
wrapping `/nix/store/nmkf70clqi4cnwqcc74ksyb62s1jigm5-matrix-synapse-0.31.1/bin/synctl'...
/nix/store/nmkf70clqi4cnwqcc74ksyb62s1jigm5-matrix-synapse-0.31.1
```

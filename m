From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.27.4 -> 0.28.1
Date: Thu, 03 May 2018 21:24:32 +0000
Message-ID: <39922.c386441254@nixpkgs.nixlore.dev>
In-Reply-To: <39922@nixpkgs.nixlore.dev>
References: <39922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39922#issuecomment-386441254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39922&attempt_id=11a29764-a2e2-4371-a81f-04151ce0e8ab)

Attempted: matrix-synapse

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/10pc0mca7j7iffwvd4yqjn6p4bsr2kwr-matrix-synapse-0.28.1/lib  /nix/store/10pc0mca7j7iffwvd4yqjn6p4bsr2kwr-matrix-synapse-0.28.1/bin
patching script interpreter paths in /nix/store/10pc0mca7j7iffwvd4yqjn6p4bsr2kwr-matrix-synapse-0.28.1
checking for references to /build in /nix/store/10pc0mca7j7iffwvd4yqjn6p4bsr2kwr-matrix-synapse-0.28.1...
wrapping `/nix/store/10pc0mca7j7iffwvd4yqjn6p4bsr2kwr-matrix-synapse-0.28.1/bin/synctl'...
wrapping `/nix/store/10pc0mca7j7iffwvd4yqjn6p4bsr2kwr-matrix-synapse-0.28.1/bin/synapse_port_db'...
wrapping `/nix/store/10pc0mca7j7iffwvd4yqjn6p4bsr2kwr-matrix-synapse-0.28.1/bin/move_remote_media_to_new_store.py'...
wrapping `/nix/store/10pc0mca7j7iffwvd4yqjn6p4bsr2kwr-matrix-synapse-0.28.1/bin/homeserver'...
wrapping `/nix/store/10pc0mca7j7iffwvd4yqjn6p4bsr2kwr-matrix-synapse-0.28.1/bin/register_new_matrix_user'...
wrapping `/nix/store/10pc0mca7j7iffwvd4yqjn6p4bsr2kwr-matrix-synapse-0.28.1/bin/hash_password'...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.2 -> 0.4.0
Date: Tue, 12 Jun 2018 08:56:55 +0000
Message-ID: <41863.c396517356@nixpkgs.nixlore.dev>
In-Reply-To: <41863@nixpkgs.nixlore.dev>
References: <41863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41863#issuecomment-396517356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41863&attempt_id=92496a0e-4c6e-49ff-84a4-c357c9ffdcc8)

Attempted: sit

Partial log (click to expand)
```
test no_records ... ok
test pgp_no_signature ... ok
test query ... ok
test record ... ok
test repo_over_named_user_query ... ok
test repo_over_named_user_filter ... ok
test pgp_signature ... test pgp_signature has been running for over 60 seconds
test pgp_signature_wrong_data ... test pgp_signature_wrong_data has been running for over 60 seconds
building of '/nix/store/bjlvibz2hrm16bizhldk7c6xc7kakzqs-sit-0.4.0.drv' timed out after 1800 seconds
error: build of '/nix/store/bjlvibz2hrm16bizhldk7c6xc7kakzqs-sit-0.4.0.drv' failed
```

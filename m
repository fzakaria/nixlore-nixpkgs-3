From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (18.09) postgresql: Enable systemd integration for 9.6+
Date: Tue, 27 Nov 2018 19:40:49 +0000
Message-ID: <51137.c442190050@nixpkgs.nixlore.dev>
In-Reply-To: <51137@nixpkgs.nixlore.dev>
References: <51137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51137#issuecomment-442190050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51137&attempt_id=6cb5eb36-ec5e-4d7d-ab2c-f7d3096680e3)

The following builds were skipped because they don't evaluate on aarch64-linux: nixosTests.postgresql_9_6, nixosTests.postgresql_10, nixosTests.postgresql_11, nixosTests.postgresql_9_5

Partial log (click to expand)
```

Cannot nix-instantiate `nixosTests.postgresql_10' because:
error: attribute 'nixosTests' in selection path 'nixosTests.postgresql_10' not found

Cannot nix-instantiate `nixosTests.postgresql_11' because:
error: attribute 'nixosTests' in selection path 'nixosTests.postgresql_11' not found

Cannot nix-instantiate `nixosTests.postgresql_9_5' because:
error: attribute 'nixosTests' in selection path 'nixosTests.postgresql_9_5' not found

```

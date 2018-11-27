From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (18.09) postgresql: Enable systemd integration for 9.6+
Date: Tue, 27 Nov 2018 19:42:47 +0000
Message-ID: <51137.c442190724@nixpkgs.nixlore.dev>
In-Reply-To: <51137@nixpkgs.nixlore.dev>
References: <51137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51137#issuecomment-442190724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51137&attempt_id=2737a654-afba-4685-a424-e280fec0c395)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.postgresql.postgresql_9_6, tests.postgresql.postgresql_10, tests.postgresql.postgresql_11, tests.postgresql.postgresql_9_5

Partial log (click to expand)
```

Cannot nix-instantiate `tests.postgresql.postgresql_10' because:
error: attribute 'postgresql_10' in selection path 'tests.postgresql.postgresql_10' not found

Cannot nix-instantiate `tests.postgresql.postgresql_11' because:
error: attribute 'postgresql_11' in selection path 'tests.postgresql.postgresql_11' not found

Cannot nix-instantiate `tests.postgresql.postgresql_9_5' because:
error: attribute 'postgresql_9_5' in selection path 'tests.postgresql.postgresql_9_5' not found

```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Collecting systemd units execution times in NixOS tests
Date: Mon, 12 Nov 2018 17:23:16 +0000
Message-ID: <47883.c437962755@nixpkgs.nixlore.dev>
In-Reply-To: <47883@nixpkgs.nixlore.dev>
References: <47883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47883#issuecomment-437962755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47883&attempt_id=36511f9c-fe33-4e4a-a7cb-0ac0edaf76ee)

Attempted: tests.boot

The following builds were skipped because they don't evaluate on aarch64-linux: tests.postgresql.postgresql100

Partial log (click to expand)
```
Cannot nix-instantiate `tests.postgresql.postgresql100' because:
error: attribute 'postgresql100' in selection path 'tests.postgresql.postgresql100' not found

```

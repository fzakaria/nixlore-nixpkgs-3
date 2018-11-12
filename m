From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Collecting systemd units execution times in NixOS tests
Date: Mon, 12 Nov 2018 17:23:11 +0000
Message-ID: <47883.c437962723@nixpkgs.nixlore.dev>
In-Reply-To: <47883@nixpkgs.nixlore.dev>
References: <47883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47883#issuecomment-437962723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47883&attempt_id=66f388b3-7a50-473e-95f0-baeba073eca2)

Attempted: tests.boot

The following builds were skipped because they don't evaluate on x86_64-linux: tests.postgresql.postgresql100

Partial log (click to expand)
```
Cannot nix-instantiate `tests.postgresql.postgresql100' because:
error: attribute 'postgresql100' in selection path 'tests.postgresql.postgresql100' not found

```

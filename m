From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/mysqlbackup: fix non-deterministic failure
Date: Thu, 10 May 2018 08:41:41 +0000
Message-ID: <40258.c387992028@nixpkgs.nixlore.dev>
In-Reply-To: <40258@nixpkgs.nixlore.dev>
References: <40258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40258#issuecomment-387992028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40258&attempt_id=0ac5c8f2-c39d-41dd-a032-ede135718f30)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.mysql-backup

Partial log (click to expand)
```
Cannot nix-instantiate `tests.mysql-backup' because:
error: attribute 'mysql-backup' in selection path 'tests.mysql-backup' not found

```

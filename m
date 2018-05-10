From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/mysqlbackup: fix non-deterministic failure
Date: Thu, 10 May 2018 08:41:22 +0000
Message-ID: <40258.c387991938@nixpkgs.nixlore.dev>
In-Reply-To: <40258@nixpkgs.nixlore.dev>
References: <40258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40258#issuecomment-387991938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40258&attempt_id=b909f788-9a08-49d4-8fd1-5b5339c6837c)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.mysql-backup

Partial log (click to expand)
```
Cannot nix-instantiate `tests.mysql-backup' because:
[31;1merror:[0m attribute 'mysql-backup' in selection path 'tests.mysql-backup' not found

```

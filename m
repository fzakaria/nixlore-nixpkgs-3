From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: init at 2020.714.0
Date: Tue, 28 Apr 2020 15:56:59 +0000
Message-ID: <85021.r401980160@nixpkgs.nixlore.dev>
In-Reply-To: <85021@nixpkgs.nixlore.dev>
References: <85021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85021#pullrequestreview-401980160
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get a build failure using `nixpkgs-review`:

```
builder for '/nix/store/1nrhdv1cgyh9r8dqmdsss9z82f3na340-osu-lazer-2020.421.0.drv' failed with exit code 2; last 10 log lines:
      0 Warning(s)
      0 Error(s)

  Time Elapsed 00:00:14.51
  installing
  Microsoft (R) Build Engine version 16.4.0+e901037fe for .NET Core
  Copyright (C) Microsoft Corporation. All rights reserved.

    osu.Desktop -> /nix/store/ghp1mgw009wnzdia1swg5piwmhba5llx-osu-lazer-2020.421.0/lib/osu/
  /nix/store/shr8mc5hx0vasv92b307mzymj2b5fxxl-stdenv-linux/setup: eval: line 1307: syntax error near unexpected token `('
cannot build derivation '/nix/store/ysx6famjfkaqn93dnb9c99i0lpbzbz07-env.drv': 1 dependencies couldn't be built
[288 built (1 failed), 10 copied (60.1 MiB), 38.4 MiB DL]
error: build of '/nix/store/ysx6famjfkaqn93dnb9c99i0lpbzbz07-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/85021
1 package failed to build:
osu-lazer
```

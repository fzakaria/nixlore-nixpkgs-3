From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Packaging several async python web libraries / databases connectors
Date: Sun, 29 Dec 2019 19:07:13 +0000
Message-ID: <76652.c569533136@nixpkgs.nixlore.dev>
In-Reply-To: <76652@nixpkgs.nixlore.dev>
References: <76652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76652#issuecomment-569533136
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-review pr --package-regex=python37Packages 76652` to limit it to only python 3.7. For some reason the build gets stuck on uvloop tests (not related to this PR).

Result of `nix-review pr 76652` [1](https://github.com/Mic92/nix-review)

  13 package were built:
- python37Packages.aiocontextvars
  - python37Packages.aiomysql
  - python37Packages.aiosqlite
  - python37Packages.aiounittest
  - python37Packages.databases
  - python37Packages.fastapi
  - python37Packages.hstspreload
  - python37Packages.httpx
  - python37Packages.orm
  - python37Packages.pydantic
  - python37Packages.python-multipart
  - python37Packages.starlette
  - python37Packages.typesystem

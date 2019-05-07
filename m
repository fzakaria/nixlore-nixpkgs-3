From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.datasette: init at 0.27
Date: Tue, 07 May 2019 16:09:02 +0000
Message-ID: <61085.c490145517@nixpkgs.nixlore.dev>
In-Reply-To: <61085@nixpkgs.nixlore.dev>
References: <61085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61085#issuecomment-490145517
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix review passes

Result of `nix-review pr 61085` [1](https://github.com/Mic92/nix-review)

  12 package were build:
- csvs-to-sqlite (python37Packages.csvs-to-sqlite ,python37Packages.datasette)
  - datasette (python37Packages.csvs-to-sqlite ,python37Packages.datasette)
  - python27Packages.csvs-to-sqlite (python37Packages.csvs-to-sqlite ,python37Packages.datasette)
  - python27Packages.httptools (python37Packages.csvs-to-sqlite ,python37Packages.datasette)
  - python27Packages.py-lru-cache (python37Packages.csvs-to-sqlite ,python37Packages.datasette)
  - python27Packages.pytest-sugar (python37Packages.csvs-to-sqlite ,python37Packages.datasette)
  - python37Packages.httptools (python37Packages.csvs-to-sqlite ,python37Packages.datasette)
  - python37Packages.py-lru-cache (python37Packages.csvs-to-sqlite ,python37Packages.datasette)
  - python37Packages.pytest-sanic (python37Packages.csvs-to-sqlite ,python37Packages.datasette)
  - python37Packages.pytest-sugar (python37Packages.csvs-to-sqlite ,python37Packages.datasette)
  - python37Packages.sanic (python37Packages.csvs-to-sqlite ,python37Packages.datasette)
  - python37Packages.uvloop (python37Packages.csvs-to-sqlite ,python37Packages.datasette)

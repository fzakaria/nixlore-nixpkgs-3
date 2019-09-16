From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sanic: 19.3.1 -> 19.6.3 (and fix websockets and other issues)
Date: Mon, 16 Sep 2019 15:28:53 +0000
Message-ID: <68321.c531829221@nixpkgs.nixlore.dev>
In-Reply-To: <68321@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321#issuecomment-531829221
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After merging in the latest master (2ff3620d0dcd) into this branch and resolving h11 conflicts nix-review passes so I'm giving my approval to this PR.

Result of `nix-review` [1](https://github.com/Mic92/nix-review) using `Linux 5.0.0-27-generic #28-Ubuntu x86_64 GNU/Linux`

  5 packages were built:
- datasette (python37Packages.datasette)
  - python37Packages.fastapi (python37Packages.datasette)
  - python37Packages.sanic (python37Packages.datasette)
  - python37Packages.starlette (python37Packages.datasette)
  - python37Packages.uvicorn (python37Packages.datasette)

It looks like the [issues with mitmproxy](https://github.com/NixOS/nixpkgs/pull/67896#issuecomment-527607751) have been resolved

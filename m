From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.azure-storage-common: 1.4.2 -> 2.0.0
Date: Tue, 20 Aug 2019 21:03:29 +0000
Message-ID: <67044.r277438982@nixpkgs.nixlore.dev>
In-Reply-To: <67044@nixpkgs.nixlore.dev>
References: <67044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67044#pullrequestreview-277438982
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breaks the other azure-storage packages, i would hold off for now.

```
[4 built (8 failed), 7 copied (0.2 MiB), 0.2 MiB DL]
error: build of '/nix/store/axsk1cg2g8vajzgvr4w0xljv59g2jw0d-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67044
8 package failed to build:
python27Packages.azure-cosmosdb-table python27Packages.azure-storage-blob python27Packages.azure-storage-file python27Packages.azure-storage-queue python37Packages.azure-cosmosdb-table python37Packages.azure-storage-blob python37Packages.azure-storage-file python37Packages.azure-storage-queue

2 package were build:
python27Packages.azure-storage-common python37Packages.azure-storage-common
```

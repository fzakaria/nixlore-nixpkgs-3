From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arrow-cpp: 0.14.1 -> 0.15.0
Date: Tue, 08 Oct 2019 06:08:07 +0000
Message-ID: <70584.r298548204@nixpkgs.nixlore.dev>
In-Reply-To: <70584@nixpkgs.nixlore.dev>
References: <70584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70584#pullrequestreview-298548204
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in the pythonPackages.awkward package
```
[7 built (3 failed), 5 copied (4.2 MiB), 0.6 MiB DL]
error: build of '/nix/store/vlwq8acx8pmcjfih9shlgmqyc675dgkn-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70584
7 package failed to build:
python27Packages.awkward python27Packages.uproot python27Packages.uproot-methods python37Packages.awkward python37Packages.ibis-framework python37Packages.uproot python37Packages.uproot-methods

5 package were build:
arrow-cpp python27Packages.google_cloud_bigquery python27Packages.pyarrow python37Packages.google_cloud_bigquery python37Packages.pyarrow
```

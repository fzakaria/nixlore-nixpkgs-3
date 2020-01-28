From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix for darwin
Date: Tue, 28 Jan 2020 21:10:35 +0000
Message-ID: <78614.r349704342@nixpkgs.nixlore.dev>
In-Reply-To: <78614@nixpkgs.nixlore.dev>
References: <78614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78614#pullrequestreview-349704342
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Passes nix-review on NixOS x86_64-linux:
```
4 package failed to build:
python37Packages.google_cloud_bigquery python37Packages.ibis-framework python38Packages.google_cloud_bigquery python38Packages.ibis-framework

15 package built:
arrow-cpp python27Packages.awkward python27Packages.pyarrow python27Packages.snowflake-connector-python python27Packages.snowflake-sqlalchemy python27Packages.uproot python27Packages.uproot-methods python37Packages.awkward python37Packages.pyarrow python37Packages.uproot python37Packages.uproot-methods python38Packages.awkward python38Packages.pyarrow python38Packages.uproot python38Packages.uproot-methods
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>

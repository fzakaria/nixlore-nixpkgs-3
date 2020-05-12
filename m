From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 0.16.0 -> 0.17.1
Date: Tue, 12 May 2020 17:52:52 +0000
Message-ID: <87638.c627497169@nixpkgs.nixlore.dev>
In-Reply-To: <87638@nixpkgs.nixlore.dev>
References: <87638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87638#issuecomment-627497169
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.awkward` is now failing due to the deprecation warning, do you mind fixing that package and then I think this is good to merge

```
https://github.com/NixOS/nixpkgs/pull/87638
6 package failed to build:
python37Packages.awkward python37Packages.uproot python37Packages.uproot-methods python38Packages.awkward python38Packages.uproot python38Packages.uproot-methods

8 package built:
arrow-cpp python37Packages.google_cloud_bigquery python37Packages.ibis-framework python37Packages.intake python37Packages.pyarrow python38Packages.google_cloud_bigquery python38Packages.intake python38Packages.pyarrow
```

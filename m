From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Backport fixes to Dask and Distributed to release-18.09
Date: Fri, 01 Feb 2019 01:57:04 +0000
Message-ID: <54974.c459577173@nixpkgs.nixlore.dev>
In-Reply-To: <54974@nixpkgs.nixlore.dev>
References: <54974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54974#issuecomment-459577173
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit I've added 2 more commits of distributed until the date that dask got updated as well. These 2 commits were additional to just distributed. I think that's safe, unless I introduce more bugs due to version incompatibilities.

Basically I stopped at 1st Nov 2018. That goes for pytest-repeat as well.

https://github.com/NixOS/nixpkgs/commits/816cc6dc8384af52f050090be2529c7ffaf44145/pkgs/development/python-modules/distributed/default.nix

https://github.com/NixOS/nixpkgs/commits/1a51abe9c12d1093527fec48edaac1e6f61f04d7/pkgs/development/python-modules/dask/default.nix

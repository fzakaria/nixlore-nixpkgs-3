From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.distributed: 1.25.2 -> 1.25.3
Date: Thu, 07 Feb 2019 21:41:13 +0000
Message-ID: <55212.c461606240@nixpkgs.nixlore.dev>
In-Reply-To: <55212@nixpkgs.nixlore.dev>
References: <55212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55212#issuecomment-461606240
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I agree that it is right to include mpi4py since it is indeed needed and separately from dask-mpi. I opened an issue that they add it as an extra dependency https://github.com/dask/distributed/issues/2516

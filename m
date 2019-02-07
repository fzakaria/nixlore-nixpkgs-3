From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.distributed: 1.25.2 -> 1.25.3
Date: Thu, 07 Feb 2019 20:55:23 +0000
Message-ID: <55212.c461592156@nixpkgs.nixlore.dev>
In-Reply-To: <55212@nixpkgs.nixlore.dev>
References: <55212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55212#issuecomment-461592156
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 dask distributed should not be packaged with mpi4py since it does not depend on it and is not mentioned in the requirements. If a user wants to have mpi4py with dask they need to install https://github.com/dask/dask-mpi. It looks like this package does not exist yet in nixpkgs

I agree that bokeh is nice to have included with distributed since the dashboard is helpful.

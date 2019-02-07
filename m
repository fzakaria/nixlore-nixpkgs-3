From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.distributed: 1.25.2 -> 1.25.3
Date: Thu, 07 Feb 2019 22:47:00 +0000
Message-ID: <55212.c461624472@nixpkgs.nixlore.dev>
In-Reply-To: <55212@nixpkgs.nixlore.dev>
References: <55212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55212#issuecomment-461624472
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` passes, as `dask-mpi` is still a part of `pythonPackages.distributed` the current change should be fine. As soon as they start splitting the project, we can fix the derivation here as well.

From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Sat, 24 Aug 2019 21:37:27 +0000
Message-ID: <67338.c524582627@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#issuecomment-524582627
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commits should be renamed:

`netcdf4:init at 1.5.1.2` -> `pythonPackages.netcdf4: enable parallel IO support` or something like that.

I would also say that your second commit (introducing `netcdffortran-mpi`) could deserve its own PR, since it is independent (about another package, not dependent on the python netcdf binding).

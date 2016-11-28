From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Succeeding pythonPackages opencv & netcdf4 not in binary cache
Date: Mon, 28 Nov 2016 09:46:49 +0000
Message-ID: <20764.c263226899@nixpkgs.nixlore.dev>
In-Reply-To: <20764@nixpkgs.nixlore.dev>
References: <20764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20764#issuecomment-263226899
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Currently I'm quite happy with only the `nix-shell` variant as most of the important compiled packages worked out of the box (numpy, pandas, ...). However it's unfortunate that the python bindings for the compiled packages opencv, netcdf, gdal, (and as you say probably most others) are not on hydra.

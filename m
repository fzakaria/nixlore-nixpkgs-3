From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal-netcdf: GDAL with netCDF format support
Date: Fri, 19 Feb 2016 18:27:50 +0000
Message-ID: <13129.c186350494@nixpkgs.nixlore.dev>
In-Reply-To: <13129@nixpkgs.nixlore.dev>
References: <13129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13129#issuecomment-186350494
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Selecting packages by name is not the best approach. Selecting them by attribute path is safer. The `nox` tool can be helpful. Install `nox` using `nix-env -iA nixpkgs.nox`, then you can use it to _search_ a package by name (e.g., `nox gdal`) and install it through its attribute path.

If you want to update your PR (as you state that your commit is bad), feel free to amend it locally and force-push to this branch.

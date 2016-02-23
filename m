From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal-netcdf: GDAL with netCDF format support
Date: Tue, 23 Feb 2016 18:00:20 +0000
Message-ID: <13129.c187819091@nixpkgs.nixlore.dev>
In-Reply-To: <13129@nixpkgs.nixlore.dev>
References: <13129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13129#issuecomment-187819091
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last bit of nitpicking: the line `netcdfSupport ? true` states that argument `netcdfSupport` is optional and, if not provided, takes the (default) value `true`. Therefore, there is no need for the change in `all-packages.nix`.

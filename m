From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal-netcdf: GDAL with netCDF format support
Date: Mon, 22 Feb 2016 19:49:32 +0000
Message-ID: <13129.c187349772@nixpkgs.nixlore.dev>
In-Reply-To: <13129@nixpkgs.nixlore.dev>
References: <13129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13129#issuecomment-187349772
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for your help!
- I corrected the optional list and name of the variable
- now, netcdf support is enabled by default into the gdal package, but still may be disabled by netcdfSupport=false.
- by the way, I updated to version 2.0.2

From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Thu, 01 Sep 2016 17:36:23 +0000
Message-ID: <18194.c244153617@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-244153617
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [`hypothesis1` package dependencies](https://github.com/NixOS/nixpkgs/blob/255c9de6efdadad09dbf1356395a4423f7de8740/pkgs/top-level/python-packages.nix#L11665), shouldn't all of these be optional:

`fake_factory django numpy pytz`

???

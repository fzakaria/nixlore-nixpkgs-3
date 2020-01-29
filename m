From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upgrade QGIS to 3.10.2
Date: Wed, 29 Jan 2020 13:07:21 +0000
Message-ID: <78755.c579747156@nixpkgs.nixlore.dev>
In-Reply-To: <78755@nixpkgs.nixlore.dev>
References: <78755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78755#issuecomment-579747156
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll file a PR for GDAL -> 3.0.3 soon (currently running `nixpkgs-review`).

proj 6.3.0 however seems to break the tests of Python package `pyproj`.

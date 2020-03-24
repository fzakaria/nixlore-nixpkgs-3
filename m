From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qgis: 3.10.1 -> 3.10.4 (+ libs)
Date: Tue, 24 Mar 2020 22:43:23 +0000
Message-ID: <83317.c603542751@nixpkgs.nixlore.dev>
In-Reply-To: <83317@nixpkgs.nixlore.dev>
References: <83317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83317#issuecomment-603542751
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think (but not tested yet, I’ll have a look when I’ll prepare the `release-20.03` backport) that I can only disable the tests with rounding issues in pyproj (arising in both versions) and it should work. But I’ll check when preparing the backport since I would prefer not to update pyproj since it removes python2 packages.

From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] darwin: miscellaneous fixes
Date: Sun, 09 Apr 2017 13:31:58 +0000
Message-ID: <24762.c292786050@nixpkgs.nixlore.dev>
In-Reply-To: <24762@nixpkgs.nixlore.dev>
References: <24762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24762#issuecomment-292786050
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this when building cwebbin, do you get the same with `nix-build -A cwebbin.src --check`?

```
unpacking source archive /private/var/folders/qv/5k4lhv3n1hg2jk29cj3smtp00000gn/T/nix-build-cwebbin-cwebbin-22p-src.drv-0/cwebbin-22p.tar.gz
output path ‘/nix/store/pb6ag3d3cznzklaqfbamfs4kk4q13mm1-cwebbin-cwebbin-22p-src’ has r:sha256 hash ‘180i5af07zhjv7cdi1wggs9b03iwj07ay7dkvfdwi1ljm6rqm4dj’ when ‘0zf93016hm9i74i2v384rwzcw16y3hg5vc2mibzkx1rzvqa50yfr’ was expected
```

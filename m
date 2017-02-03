From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Python package updates and new fetchers
Date: Fri, 03 Feb 2017 08:34:26 +0000
Message-ID: <22345.c277192401@nixpkgs.nixlore.dev>
In-Reply-To: <22345@nixpkgs.nixlore.dev>
References: <22345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22345#issuecomment-277192401
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upgrading requests-mock to 1.3.0 fixes that issue.

I think we should just upgrade this one.

> pythonPackages.cinderclient doesn't build either (possibly due to my local requests-mock bump), and bumping that package to try fix the build fails with too low version of oslo-utils (need >=3.18).

I kind of stopped caring about packages that are without maintainers. The more packages we have, the harder it gets to perform upgrades since something always breaks.

> oslo-utils (need >=3.18).

Furthermore, the whole oslo thing (that includes cinderclient) needs an upgrade.

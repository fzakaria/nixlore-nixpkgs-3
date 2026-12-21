From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freediameter: 1.6.0-unstable-2026-11-29 -> 2.0.1-unstable-2026-12-16
Date: Mon, 21 Dec 2026 08:36:42 +0000
Message-ID: <600171.c7906418202@nixpkgs.nixlore.dev>
In-Reply-To: <600171@nixpkgs.nixlore.dev>
References: <600171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600171#issuecomment-7906418202
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221083642.g9T2ssjHBGa-R9rBT8nCHe3HDZjb5smdbQzPlMS6P7o@z>

> [GHSA-wh7x-92vw-fwqx](https://github.com/advisories/GHSA-wh7x-92vw-fwqx)

This is already fixed for [`1.6.0-unstable-2026-11-29`](https://github.com/freeDiameter/freeDiameter/commit/04cb69730fce0d9a58956ee798543a8127287e71) in https://github.com/freeDiameter/freeDiameter/commit/dbf94ea90d5303730b633afb8c1784a379ec5526 (already [in 26.11](https://search.nixos.org/packages?channel=26.11&query=freediameter)). Don't know how many breaking changes there are between that release and `2.0.1-unstable-2026-12-16`, but we don't have to backport this if we're concerned about that security issue.

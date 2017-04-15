From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build with clang 4.0?
Date: Sat, 15 Apr 2017 09:05:35 +0000
Message-ID: <24115.c294281419@nixpkgs.nixlore.dev>
In-Reply-To: <24115@nixpkgs.nixlore.dev>
References: <24115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24115#issuecomment-294281419
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukego Nix 1.12 will [support specifying sha256](https://github.com/NixOS/nix/commit/06bbfb6004942bfcddd930e746ee7a2bfe5c3872), but it's in development for more than a year. Lots of new changes, we are slowly pushing for a release.

Meanwhile there aren't many alternatives. Upgrading to Nix 1.12 trivial, but it's not trivial to downgrade (due to sqlite schema changes).

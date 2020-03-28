From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/release-combined.nix: fix tested/supportedSystems (master version of #82886)
Date: Sat, 28 Mar 2020 09:36:14 +0000
Message-ID: <83249.c605419758@nixpkgs.nixlore.dev>
In-Reply-To: <83249@nixpkgs.nixlore.dev>
References: <83249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83249#issuecomment-605419758
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My assumption was that @edolstra cut the dependency on other platforms intentionally in 2de3caf, but the commit doesn't explicitly comment on that point (say, some reasons)

We can still do that if we want, I just wanted to get to a base version that is close to the original and allows to easily select tests that only run on aarch64. I decided to keep everything that could possibly work on aarch64 (BIOS tests definitely won't) since it was the easiest criteria.

From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "LTS Haskell 14.0"
Date: Sun, 11 Aug 2019 21:51:23 +0000
Message-ID: <66493.c520264008@nixpkgs.nixlore.dev>
In-Reply-To: <66493@nixpkgs.nixlore.dev>
References: <66493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66493#issuecomment-520264008
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its most likely c4d321494e993365621a9844e930f87df0d87a00 in particular, so maybe its enough to revert that. But that could lead to regressions. Seems safest to revert completely until @peti can look into it.

From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Tue, 26 May 2020 22:30:08 +0000
Message-ID: <82342.r418722995@nixpkgs.nixlore.dev>
In-Reply-To: <82342@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#pullrequestreview-418722995
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Besides wording suggestions by @cole-h, LGTM as far as I'm concerned.

Tested on some of the packages I maintain:
- `bandwhich`
- `emplace`
- `nushell`

All of those seem to build and pass tests.

Reviewed-by: Br1ght0ne <Br1ght0ne@users.noreply.github.com>

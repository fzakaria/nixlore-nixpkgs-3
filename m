From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/aiohttp: disable test on 32bit platforms
Date: Tue, 18 Feb 2020 00:37:49 +0000
Message-ID: <80388.c587215466@nixpkgs.nixlore.dev>
In-Reply-To: <80388@nixpkgs.nixlore.dev>
References: <80388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80388#issuecomment-587215466
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg only runs aarch64 and x86_64 with the test command, we could do `ofborg build pkgsi686Linux.nixosTests.login` to verify

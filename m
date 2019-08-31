From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: disable transparent huge pages (TLP) before starting Redis
Date: Sat, 31 Aug 2019 19:06:49 +0000
Message-ID: <67768.c526857728@nixpkgs.nixlore.dev>
In-Reply-To: <67768@nixpkgs.nixlore.dev>
References: <67768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67768#issuecomment-526857728
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The service fails to startup, see the gitlab vm log from [#67770 (review)](https://github.com/NixOS/nixpkgs/pull/67770#pullrequestreview-282112596).

Maybe I am blind or something, but to me eyes that snippet contains zero information about Redis. All I see are log messages from Gitlab, which is not the same thing, no? Anyhow, this is probably not the right place to discuss this topic anyway. https://github.com/NixOS/nixpkgs/pull/67845 probably is.

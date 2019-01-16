From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discord: 0.0.5 -> 0.0.8 [backport to release-18.09]
Date: Wed, 16 Jan 2019 01:35:50 +0000
Message-ID: <54018.c454617686@nixpkgs.nixlore.dev>
In-Reply-To: <54018@nixpkgs.nixlore.dev>
References: <54018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54018#issuecomment-454617686
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the git history [`paxmark` was removed from stdenv](https://github.com/NixOS/nixpkgs/commit/1b146a8c6f55b23981c3817d8346f95bb3a799fe#diff-ec90eee065c44b72c6000faa6d9078c2).

But that's not on 18.09. Shouldn't matter however if we remove it since it's not actually useful.

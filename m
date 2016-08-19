From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: fix etc priority
Date: Fri, 19 Aug 2016 20:59:27 +0000
Message-ID: <16730.c241133698@nixpkgs.nixlore.dev>
In-Reply-To: <16730@nixpkgs.nixlore.dev>
References: <16730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16730#issuecomment-241133698
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar 

> That said, I may have skipped some unresolved problem arised in this thread -- are there any?

There shouldn't be anymore problems.

The only thing that I couldn't check is the `tests.installer.simple` test working fine as it keeps failing on my test machine for random reasons (even when using stable channels).

In theory, the `symlinkJoin` -> `buildEnv` change should fix the problem raised in https://github.com/NixOS/nixpkgs/issues/16983.

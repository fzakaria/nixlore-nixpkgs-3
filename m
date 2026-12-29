From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: 0.3.0-rc.4 -> 0.4.0-rc.1
Date: Tue, 29 Dec 2026 18:18:30 +0000
Message-ID: <607731.c8195371924@nixpkgs.nixlore.dev>
In-Reply-To: <607731@nixpkgs.nixlore.dev>
References: <607731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607731#issuecomment-8195371924
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd gladly take this but neither package maintainer has commit access. Given it's holidays I don't really want to bother a maintainer with commit access to get the final approval unless there were important security fixes involved.


Currently we rely on the @r-ryantm bot running automated updates ([configured here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/de/deepseek-harness/package.nix#L115-L120)). It works alright. I think it'd work faster if the org had loads of money to spend in CI, but I'd assume that's not the case and the generous donations on compute and money are simply not enough to keep all the packages fresh and cached.

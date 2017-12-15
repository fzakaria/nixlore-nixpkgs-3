From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs unstable breaks stackage 7.XX
Date: Fri, 15 Dec 2017 10:00:02 +0000
Message-ID: <32704.c351964456@nixpkgs.nixlore.dev>
In-Reply-To: <32704@nixpkgs.nixlore.dev>
References: <32704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32704#issuecomment-351964456
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The codebase between ghc801 and ghc802 is merely identical, the overhead maintaining either one or both is negligable.

But we're back to discussing ownership of code, can certain part of nixpkgs be owned by multiple maintainers in effective manner?

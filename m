From: "lucafavatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] androidenv: update generated expressions
Date: Fri, 13 Mar 2020 22:09:28 +0000
Message-ID: <82118.c598945911@nixpkgs.nixlore.dev>
In-Reply-To: <82118@nixpkgs.nixlore.dev>
References: <82118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82118#issuecomment-598945911
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once the examples pass with upstream, I shall update those examples for showing they still pass with the changes in this PR #82118 .

Tests are passing with upstream on CI at https://github.com/svanderburg/nix-androidenvtests/pull/12 - @svanderburg could you please consider merging that, enabling Travis CI in that repo? It would help future updates in this (nixpkgs) repo.

I still need to run the tests in svanderburg/nix-androidenvtests with the changes in this (#82118) PR, though I will not arrive at doing that for now. Help is welcome.

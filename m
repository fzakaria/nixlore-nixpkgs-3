From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc has perl in closure
Date: Thu, 22 Oct 2015 15:43:59 +0000
Message-ID: <10541.c150266979@nixpkgs.nixlore.dev>
In-Reply-To: <10541@nixpkgs.nixlore.dev>
References: <10541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10541#issuecomment-150266979
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well technically we could have a separate output for `ghc-split` that wouldn't be needed at runtime, but not sure if that's even feasible.

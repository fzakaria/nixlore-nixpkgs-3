From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cabal builder: enable SSE2 on i686
Date: Sun, 31 Aug 2014 20:18:18 +0000
Message-ID: <2111.c53999981@nixpkgs.nixlore.dev>
In-Reply-To: <2111@nixpkgs.nixlore.dev>
References: <2111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2111#issuecomment-53999981
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's perfectly okay to add the appropriate flags to enable SSE to the `math-functions` build expression. I'd rather not add those flags to the default builder, though, unless there's some sort of consensus on the nix-dev mailing list in favor of doing so. I'll close the PR for now, but I'll ask for opinions on the list ASAP, so maybe we can revive this topic later.

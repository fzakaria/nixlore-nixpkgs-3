From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] trivial-builders: inherit lib functions into global scope
Date: Tue, 28 Jul 2026 00:50:06 +0000
Message-ID: <519141.c5098573608@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141#issuecomment-5098573608
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260728005006.84QMkeBk-DOKr_WhzG4DHe_g0gDtwZoPT6Kv75sTbGk@z>

> [philiptaron/nixpkgs@pr-519141](https://github.com/philiptaron/nixpkgs/tree/pr-519141) if you want to compare (I think that's the right rebase)

Diffed this one compared to mine. My rebase appears to be a strict superset, with a few extra inherits for some builtins, and some logic moved to higher scopes.

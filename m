From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.6.4 -> 8.6.5
Date: Mon, 13 Aug 2018 00:26:31 +0000
Message-ID: <44683.r145493084@nixpkgs.nixlore.dev>
In-Reply-To: <44683@nixpkgs.nixlore.dev>
References: <44683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44683#pullrequestreview-145493084
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hmm, ambiguity in ofborg.

[`vips` itself was successful](https://gist.github.com/621774ff6c51d6bd1ead6ccac9313fcf); as can be seen using `nix log /nix/store/z1ac09qn2y28ck6ld5jag78yjy525d0r-vips-8.6.5.drv`.

Failure in the dependent was already present on `master` for aarch64.

> ```
> cannot build derivation '/nix/store/1srwf2h02rl889wnkwncrlc5gsjw000l-photoflow-unstable-2018-03-06.drv': 1 dependencies couldn't be built
> ```

Reviewed-by: samueldr <samueldr@users.noreply.github.com>

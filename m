From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs broken due to lens >= 4.12
Date: Fri, 24 Jul 2015 14:36:22 +0000
Message-ID: <8948.c124543130@nixpkgs.nixlore.dev>
In-Reply-To: <8948@nixpkgs.nixlore.dev>
References: <8948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8948#issuecomment-124543130
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how to detect when a Hackage update will break ghcjs

We detect that breakage via Hydra. Whoever is configured in the `meta.maintainer` field of the `ghcjs` expression receives an automatic e-mail every time the build fails.

> I think it would be a good idea to leave this ticket open until the issue is actually resolved.

What do we gain by keeping this ticket open?

From: "spl" <spl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs broken due to lens >= 4.12
Date: Fri, 24 Jul 2015 06:26:35 +0000
Message-ID: <8948.c124345079@nixpkgs.nixlore.dev>
In-Reply-To: <8948@nixpkgs.nixlore.dev>
References: <8948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8948#issuecomment-124345079
X-GitHub-Login: spl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I'm not sure I understand.

It seems like you're suggesting a way to keep ghcjs building in its current state with the current nixpkgs. That's fine, of course. If there is a maintainer for the ghcjs package, the work doesn't sound like too much. If there is no maintainer, a simpler solution to a broken ghcjs would be to mark it broken and note the reason, allowing somebody else to fix it when possible.

On the other hand, I'm asking how to detect when a Hackage update will break ghcjs. Is there any existing automated procedure/infrastructure for testing Nix packages against other package updates? Is it not possible to add ghcjs to that?

Lastly, I think it would be a good idea to leave this ticket open until the issue is actually resolved.

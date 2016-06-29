From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Wed, 29 Jun 2016 20:40:28 +0000
Message-ID: <10597.c229481662@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-229481662
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh thanks for sharing this. I believe this is currently the best/only option, but I would not count that method as imperative.

Some time ago I opened a PR for adding runtime dependencies to matplotlib: https://github.com/NixOS/nixpkgs/pull/13939. This was rejected with the motivation that the right way to install packages was using the buildEnv function.

I think this should be considered again, if people want to imperatively install python packages and submits patches that don't interfere other ways of installing other packages, can't those be accepted?

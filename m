From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium 71 backport to stable
Date: Thu, 06 Dec 2018 04:31:59 +0000
Message-ID: <51602.c444744993@nixpkgs.nixlore.dev>
In-Reply-To: <51602@nixpkgs.nixlore.dev>
References: <51602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51602#issuecomment-444744993
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how much churn would adding clang 7 be in comparison of doing GCC patches?

As you yourself probably remember, GCC patches are doable, if somewhat of a hassle, and how many more chromium releases could there be anyway, before next nixos stable? If we were to go that route, I'll be switching master back to gcc as well for now (sorry, @volth).

OTOH, nixos is supposed to be good at stuff like doing a custom clang 7. What I don't know, though, is the impact on hydra and whether we can afford it.

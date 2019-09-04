From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.wsmatrix: new package
Date: Wed, 04 Sep 2019 23:43:25 +0000
Message-ID: <67876.c528135325@nixpkgs.nixlore.dev>
In-Reply-To: <67876@nixpkgs.nixlore.dev>
References: <67876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67876#issuecomment-528135325
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I think we might also deprecate workspace-grid, since it's:
>
>1.    not even available (its nix definition isn't imported)
>2.    unmaintained, with wsmatrix taking it over.

Reference for the unmaintained statement: https://github.com/workspace-grid/workspace-grid/issues/120. I can't speak to the maintained status of it, though there's some discussion on that thread. I'd typically be against removing it without a definite unmaintained status, but given your reasoning plus the fact that it doesn't work in 3.32 (the only gnome version currently supported in nixpkgs), there doesn't seem to be much harm. That said, I'll defer to @aneeshusa on removing it since they're listed as the maintainer.

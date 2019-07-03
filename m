From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdesktop: 1.8.3 -> 1.8.6 (security release)
Date: Wed, 03 Jul 2019 21:22:14 +0000
Message-ID: <64265.c508259563@nixpkgs.nixlore.dev>
In-Reply-To: <64265@nixpkgs.nixlore.dev>
References: <64265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64265#issuecomment-508259563
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This also requires adding a `preConfigure` step and `autoconf`/`automake` build deps.

You should be able to use `autoreconfHook` instead.

From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: fix build
Date: Wed, 27 Jul 2016 16:31:23 +0000
Message-ID: <17309.c235642336@nixpkgs.nixlore.dev>
In-Reply-To: <17309@nixpkgs.nixlore.dev>
References: <17309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17309#issuecomment-235642336
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti This is the change we discussed yesterday, where certain packages need to be held back now since their most-recent versions no longer work with ghc 7.10 (and thus ghcjs).  It would be great to get your feedback on it.

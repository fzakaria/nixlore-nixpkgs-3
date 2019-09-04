From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.wsmatrix: new package
Date: Wed, 04 Sep 2019 19:14:14 +0000
Message-ID: <67876.c528043953@nixpkgs.nixlore.dev>
In-Reply-To: <67876@nixpkgs.nixlore.dev>
References: <67876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67876#issuecomment-528043953
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we might also deprecate `workspace-grid`, since it's:

1. not even available (its nix definition isn't imported)
2. unmaintained, with `wsmatrix` taking it over.

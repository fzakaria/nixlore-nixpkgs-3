From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.foo.overrideDerivation does not put new buildInputs in OCAMLPATH
Date: Fri, 21 Oct 2016 16:11:41 +0000
Message-ID: <19718.c255418936@nixpkgs.nixlore.dev>
In-Reply-To: <19718@nixpkgs.nixlore.dev>
References: <19718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19718#issuecomment-255418936
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That shoud work with `overrideAttrs` function from #18660.
I'll try it a bit later; please write here if that successfully deals with the problem.

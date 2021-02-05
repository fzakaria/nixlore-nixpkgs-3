From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *** abort because of serious configure-time warning from Cabal
Date: Fri, 05 Feb 2021 13:16:19 +0000
Message-ID: <32586.c774026925@nixpkgs.nixlore.dev>
In-Reply-To: <32586@nixpkgs.nixlore.dev>
References: <32586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32586#issuecomment-774026925
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building a non-trivial package with any version other than the one your compiler offers is very hard and may, in fact, be flat-out impossible.

I'm trying to understand this statement. What do you mean by the "compiler offering" a version of a package? Can a library that is **not** a dependency of `ghc`, still run into this issue? @peti

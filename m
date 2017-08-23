From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine fails to execute 64bit binaries
Date: Wed, 23 Aug 2017 08:00:07 +0000
Message-ID: <28486.c324252471@nixpkgs.nixlore.dev>
In-Reply-To: <28486@nixpkgs.nixlore.dev>
References: <28486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28486#issuecomment-324252471
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is a totally different issue. The error message i get (without strace) is:
`/nix/store/j81q9mxs0mnic8pdra6qmhph0cwcrf01-wine-wow-2.14-staging/bin/.wine64-wrapped: not an i386 ELF binary... don't know how to load it`

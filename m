From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell's glib library does not build on Darwin
Date: Sun, 04 May 2014 20:29:11 +0000
Message-ID: <2486.c42143898@nixpkgs.nixlore.dev>
In-Reply-To: <2486@nixpkgs.nixlore.dev>
References: <2486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2486#issuecomment-42143898
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley, it's probably best to test this patch by adding appropriate `configureFlags` to a specific package, i.e. ghc-mod. Only after we're sure that the @rpath syntax works as expected should we try to merge that change into the generic builder.

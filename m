From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Fri, 15 May 2020 10:41:42 +0000
Message-ID: <76653.c629165180@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-629165180
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One issue is most libraries don't seem to be publishing a release when a new agda version comes out though I was just planning on pinning some commits for each so that they at least work
> 
> You mean pinning an agda commit or a library commit?
> 
> Yeah, `nixpkgs` could play the role that `stackage` plays in the Haskell world. (Except that the Agda ecosystem a few orders of magnitude smaller.)

By that I mean that we can ping the library maintainers in a more systematic way, and point them to a reproducible failing build.

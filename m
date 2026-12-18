From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 3.4.3 -> 4.0.0
Date: Fri, 18 Dec 2026 19:17:51 +0000
Message-ID: <603364.c7850850454@nixpkgs.nixlore.dev>
In-Reply-To: <603364@nixpkgs.nixlore.dev>
References: <603364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364#issuecomment-7850850454
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218191751.tCtCs0a-UuwZqlLfsoPPfTQGxFtQ0dI8QJLBRiwKYy0@z>

> > Btw, do you know if there's a way not to take any settings from the DB?
> 
> Not without patching

Honestly, I would appreciate Nixpkgs having an optional patch for that and introducing a NixOS option `ignoreDBConfig`.

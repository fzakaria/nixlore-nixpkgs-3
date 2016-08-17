From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: Fixed-point combinator
Date: Wed, 17 Aug 2016 20:20:35 +0000
Message-ID: <17428.c240535019@nixpkgs.nixlore.dev>
In-Reply-To: <17428@nixpkgs.nixlore.dev>
References: <17428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17428#issuecomment-240535019
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus thanks for checking it out.

Calling `pkgs/development/interpreters/python/interpreter.nix` returns a set (I need a name for this set!) that includes a package set. You can give `interpreter.nix` overrides. 

I will add to the set which has no name yet a small function that allows you to easily build a new set for that interpreter. I think that would be very convenient.

I'm a bit short in time atm but will get back to you!

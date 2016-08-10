From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: standardize multi-versioning suffix pattern in all-packages.nix
Date: Wed, 10 Aug 2016 08:54:26 +0000
Message-ID: <17625.c238805666@nixpkgs.nixlore.dev>
In-Reply-To: <17625@nixpkgs.nixlore.dev>
References: <17625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17625#issuecomment-238805666
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin could you give an example of when another pattern would be ambigious?

Thinking a bit further about it. We also have suffixes like `-unstable` and. To stay in line with those we should maybe have `package-VV` (or `package-V_V` although I find that rather ugly and confusing) instead?

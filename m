From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: mark as broken
Date: Fri, 09 Feb 2018 18:48:43 +0000
Message-ID: <34771.c364522906@nixpkgs.nixlore.dev>
In-Reply-To: <34771@nixpkgs.nixlore.dev>
References: <34771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34771#issuecomment-364522906
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm of the opinion we should not bother with these kind of applications until we approach a NixOS release.

Earlier today I was thinking of a way we could have a custom `meta.broken` that would print a message that this package needs to be fixed before a NixOS release.

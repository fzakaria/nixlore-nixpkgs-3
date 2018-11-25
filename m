From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt/neomutt: work around S/MIME issues with `application/pgp-encrypted`
Date: Sun, 25 Nov 2018 03:03:25 +0000
Message-ID: <50927.c441411721@nixpkgs.nixlore.dev>
In-Reply-To: <50927@nixpkgs.nixlore.dev>
References: <50927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50927#issuecomment-441411721
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe mime-types-9 is outdated.

@c0bw3b I figured that, but I orignally thought that it would be best to use the default MIME database distributed with the package.

I'll have a deeper look at `mailcap` tomorrow (the patch itself seems good), then we can optionally merge that PR and continue with the discussion here whether to use `mailcap` for MIME discovery :)

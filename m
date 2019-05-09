From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upower: 0.99.9 -> 0.99.10
Date: Thu, 09 May 2019 20:08:15 +0000
Message-ID: <61174.c491047318@nixpkgs.nixlore.dev>
In-Reply-To: <61174@nixpkgs.nixlore.dev>
References: <61174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61174#issuecomment-491047318
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, thanks! Scratching my head re:how we didn't pick up this release until now (apparently released 2019-02-02), but that's just a curiosity :).
> 
> Hopefully they cut a new release soon--or I suppose we could pick the 4 or so commits following this release, for dbus/systemd service touchups + hardening. Probably best to wait a bit :).

Oh I already assumed you were thinking about this (it's a race against dtzWill-update :rofl: )

I think it's just good to just merge this now since it was bugfixes (I don't like things to sit), I expect them to cut a release for sure before 19.09.

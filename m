From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.0.6
Date: Thu, 17 May 2018 19:36:50 +0000
Message-ID: <35602.c389983951@nixpkgs.nixlore.dev>
In-Reply-To: <35602@nixpkgs.nixlore.dev>
References: <35602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35602#issuecomment-389983951
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cablehead/python-consul/pull/182 was merged, we just have to upgrade it in nixpkgs now. With that, my personal blockers would be gone.

> There is a list of software which the active contributors do not use in production so an update with breaking change (or keeping an outdated version) would be unnoticed for long time.
> 
> I guess consul is one of them.

I use that but I use nixpkgs stable releases, with fixes cherry-picked on top, not `master`, so I'd notice breaking changes outside of my own cherry-picks only when upgrading to the next nixpkgs release. But I usually follow upstream quite closely with the cherry-picks.

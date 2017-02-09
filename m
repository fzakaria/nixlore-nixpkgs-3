From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 1.0.18 -> 20170209.17b641d
Date: Thu, 09 Feb 2017 22:05:16 +0000
Message-ID: <22600.c278789332@nixpkgs.nixlore.dev>
In-Reply-To: <22600@nixpkgs.nixlore.dev>
References: <22600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22600#issuecomment-278789332
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like a good idea. So something like `keybase-stable` for the old version? (Someone have a better name?) Or should it be the other way around, with `keybase` pointing to the old version, and  `keybase-unstable` pointing to this version?

But to justify these particular commits: this is the same version as you would get if you'd go to <https://keybase.io/download> and download the software. So this is, to some extent, an "official" release.

In any case, I think we should go with your suggestion because of the reason you gave. If anyone wants to do that, feel free to take the lead. If not, I'll try to give it a go.

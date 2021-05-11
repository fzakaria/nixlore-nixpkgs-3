From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add docs
Date: Tue, 11 May 2021 15:19:21 +0000
Message-ID: <86288.r656862905@nixpkgs.nixlore.dev>
In-Reply-To: <86288@nixpkgs.nixlore.dev>
References: <86288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86288#pullrequestreview-656862905
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this covers all the most important parts.

Maybe a mention of tracker/tracker-miners services would also be worth it? I personally disable both because I do not benefit from its features e.g. file indexing and so see them as a bit of a waste - but it would need a big warning about how much it breaks the core experience, e.g. gnome-music just not working at all.

I think a bigger warning about switching display managers would also be good at that point, as the default behaviour is fairly dangerous, since it won't lock on suspend, etc. Easy to overlook the way it's placed now.

Reviewed-by: amaxine <amaxine@users.noreply.github.com>

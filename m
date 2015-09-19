From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wmii and libixp updated to use hg
Date: Sat, 19 Sep 2015 14:19:43 +0000
Message-ID: <9609.c141672672@nixpkgs.nixlore.dev>
In-Reply-To: <9609@nixpkgs.nixlore.dev>
References: <9609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9609#issuecomment-141672672
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still would be nice to track the problem down. The only change I can think of is that it uses `~/.wmii-hg` not `~/.wmii-3.5`. I really should have documented that in the release notes, I will open a PR later, sorry.

Also, check which `wmii` `slim` is launching, it may be a different one to what you are launching manually.

From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Thu, 09 Aug 2018 14:30:55 +0000
Message-ID: <40399.c411778155@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-411778155
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl Thank you! :tada: If you don't mind, I can make those same changes and force-push a rebased version onto your branch.

I actually think the "bells and whistles" are slightly more straightforward than a version with specific handling for some things. Do you see a disadvantage in including the changes? That way we don't break the module's interface in `master` so much (it *is* unstable, but still :wink:)

From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.10.3 -> 5.10.4
Date: Wed, 19 Jul 2017 11:39:12 +0000
Message-ID: <27491.r50879436@nixpkgs.nixlore.dev>
In-Reply-To: <27491@nixpkgs.nixlore.dev>
References: <27491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27491#pullrequestreview-50879436
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested these changes myself. Looks good!

Let's wait to merge this until after the next `staging` merge. Everything Qt-related is broken in `master` at the moment, so if we merge this, it will just be broken too. Because it's not in master, it will only delay the channel update.

Reviewed-by: ttuegel <ttuegel@users.noreply.github.com>

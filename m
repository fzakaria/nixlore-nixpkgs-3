From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: fix etc priority
Date: Sat, 16 Jul 2016 10:39:07 +0000
Message-ID: <16730.c233124438@nixpkgs.nixlore.dev>
In-Reply-To: <16730@nixpkgs.nixlore.dev>
References: <16730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16730#issuecomment-233124438
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes I've merged master to staging -- if you rebase you can then revert the revert and make your fixes.

FWIW I've tried to fix #16983  yesterday but no luck -- when I add `lndir` to the closure I get weird evaluation errors instead.

From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-fancy: Bugfix, make scrot overwrite file
Date: Sat, 31 Aug 2019 13:37:32 +0000
Message-ID: <67825.c526831284@nixpkgs.nixlore.dev>
In-Reply-To: <67825@nixpkgs.nixlore.dev>
References: <67825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67825#issuecomment-526831284
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just noticed a mistake in the commit message, i won't rebase & force push in order to preserve the reviewer state but whoever merges this probably wants to fix:

> ... This commit makes the i3lock-fancy use `scrot -z -o` instead of just `scrot -o`.

to 

>... This commit makes the i3lock-fancy use `scrot -z -o` instead of just `scrot -z`.

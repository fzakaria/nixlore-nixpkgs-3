From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn Time is missing runtime dependencies
Date: Sun, 01 May 2016 13:09:11 +0000
Message-ID: <15120.c216041002@nixpkgs.nixlore.dev>
In-Reply-To: <15120@nixpkgs.nixlore.dev>
References: <15120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15120#issuecomment-216041002
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the old version to run with the changes from #15133.

The PR doesn't exactly fix a problem related to udev, but it does allow building/running popcorntime on nixpkgs/master. I'm not entirely sure that'll solve the problem for you, but it is running now here with the udev fix that was applied earlier.

0.4.0-2 also works (https://github.com/bobvanderlinden/nixpkgs/tree/popcorntime-0.4.0-2), but I'll wait with a PR until the nwjs changes are merged.

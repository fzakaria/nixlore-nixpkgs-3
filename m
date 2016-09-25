From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Sun, 25 Sep 2016 21:10:17 +0000
Message-ID: <18934.c249446892@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249446892
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that the argument for keeping them is the same as the argument for using Nix in general: a declarative specification of what is installed, and especially if one uses `melpa` packages, the ability to roll-back from upgrades that break things.

@ttuegel If your only concern is effort in keeping them up to date, then I would be happy to take on that task; the fact is, I've been regenerating them every week or two for the last few months anyway, I've just not necessarily submitted the changes out of a desire to avoiding excessive churn and/or too many requests for you to merge stuff.  In fact, I finished regenerating a new package set about 15 minutes before I saw this issue. :)

Of course, if there are other considerations that make you think it is a bad idea---rather than it just being a task you don't want to feel obliged to keep on top of---I'm also fine with that; as you say, some improvements in 25.1 make it feel less tedious to do it that way.  But if it's just the time and attention issue, I feel comfortable I could take up that slack.

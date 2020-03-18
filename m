From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Wed, 18 Mar 2020 02:44:01 +0000
Message-ID: <80402.c600396073@nixpkgs.nixlore.dev>
In-Reply-To: <80402@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#issuecomment-600396073
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Specifically the fact that I've been posting this PR in #nixos on freenode almost every day, hoping someone would pay attention to it and maybe even merge it. I have nothing against the back and forth and PR critique, but the fact that it's so common for PRs to just be ignored for _years_, and the fact that this one was repeatedly ignored for days despite working on most levels at every stage is what bothers me.

@bqv @bignaux I think we all agree with the sentiment, but I also think your're being _slightly_ unfair to the process.

You've packaged a proprietary, Qt GUI app and faced multiple bumps along the way; that makes it quite a bit harder than the average package (of which we do merge many, especially the easy ones, quite quickly).

You've fixed all the bumps and done a good job!

There are lots of people who appreciate that you've put in the time to get it done, and there will be much more in the future now that it's easily installable.

The right thing to do now is to PR yourself as co-maintainer into https://github.com/NixOS/nixpkgs/blob/70fe917d267467e3bce1864943076419bfc9cdf7/pkgs/applications/networking/instant-messengers/ripcord/default.nix#L66

This (having more maintainers) is what will solve the fundamental issue.

(Also, building more automation is [on the way](https://discourse.nixos.org/t/steps-towards-even-more-pr-automation/5634/15), and it will likely reduce load on nixpkgs PRs significantly, and thus free up more reviewer time.)

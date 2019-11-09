From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: clean up versions
Date: Sat, 09 Nov 2019 00:05:25 +0000
Message-ID: <72914.c552037899@nixpkgs.nixlore.dev>
In-Reply-To: <72914@nixpkgs.nixlore.dev>
References: <72914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72914#issuecomment-552037899
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm not sure what's actually required for a PR here.

I also don't know what the wine maintainers want.

My motivation is to get the repology error fixed.

So i would remove "staging" from "wine-4.14-staging".

>Seems odd that it was so easy and nobody else already PRed it.

There is a lot that can be improved in nixpkgs that is quiet easy! For example i'm currently fixing package versions that produce errors in repology. https://github.com/NixOS/nixpkgs/pull/72922

There are 586 known problems left to fix: https://repology.org/repository/nix_unstable/problems

There are 4997 outdated packages in nixpkgs unstable: https://repology.org/projects/?inrepo=nix_unstable&outdated=1

Most of them probably quiet easy to update, but someone has to invest the time. Maybe there is already a PR that is not merged yet. A review can help to speed it up!

But we are already the best distro when it comes to up-to-date packages! https://repology.org/repositories/graphs

And we might supersede AUR in the future with total number of packages. But at the same time, many common packages are not in nixpkgs...

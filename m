From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Change the default display manager
Date: Tue, 26 Sep 2017 12:49:42 +0000
Message-ID: <12516.c332187474@nixpkgs.nixlore.dev>
In-Reply-To: <12516@nixpkgs.nixlore.dev>
References: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516#issuecomment-332187474
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that for users with non-ASCII characters in their password (and with a corresponding localized keyboard), currently neither SLiM nor GDM are usable due to #29802 & #14318, respectively. LightDM however _does_ work for them.

IMHO, for the **default**, usability (as in "Can it be used _at all_?", not just "How easy is it to use?") should be valued higher than number and size of dependencies.

As a new user, I should not have to try all available display managers to find out which one(s) are working for me and which ones aren't. Those aiming for minimal (yet graphical) installations are likely to be more advanced (and maybe more patient) users.

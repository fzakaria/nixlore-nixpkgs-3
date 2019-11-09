From: "aristaeus" <aristaeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: drop module
Date: Sat, 09 Nov 2019 08:53:39 +0000
Message-ID: <72961.c552080171@nixpkgs.nixlore.dev>
In-Reply-To: <72961@nixpkgs.nixlore.dev>
References: <72961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72961#issuecomment-552080171
X-GitHub-Login: aristaeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into setting up AWstats a few weeks ago, but after 5 minutes couldn't work out how to use this module. For example, there is no option to specify log locations - it seems like this module assumes you're only serving one website, and that website is using apache.

I was planning to roll my own solution - and have been umming and ahing about pushing it upstream. My main concern was breaking backwards compatibility - but if the alternative is removal then that probably isn't a problem.

So I'd be happy to take ownership of this and do some refactoring to make it more flexible.

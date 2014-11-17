From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update aliceml to use git version of Alice ML
Date: Mon, 17 Nov 2014 21:04:04 +0000
Message-ID: <5013.c63375392@nixpkgs.nixlore.dev>
In-Reply-To: <5013@nixpkgs.nixlore.dev>
References: <5013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5013#issuecomment-63375392
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the make system of aliceml has a bit of legacy cruft I want to eventually remove, like the 'wget' usage. Eventually it won't need those patches but I'm not sure if I'll get time to make changes and test before the cutoff date and thought it was better to get it done so the old aliceml and dependency on gcc 3.4 could be removed.

I have not tested on platforms other than x86_64. I'll try an i686 virtual machine today and report back. I can't test on others unfortunately.

I'll take a look at that build error shown above too. I'm not sure why it would be working on my machine and not there.

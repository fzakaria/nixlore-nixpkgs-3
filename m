From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Sun, 06 Dec 2015 08:56:32 +0000
Message-ID: <11254.c162288581@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-162288581
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laMudri Thanks for the input. This PR might take some take to get ready as it still require some work, tests and documentation. I hope we can get some more work done during this month Tokyo NixOS meetup.

I should be able to push an updated version of the PR based on current master with a few more commits for uim and ibus this week so you could use it and push your updates on that branch.

But as your work is more likely to be merged in master before this PR, using the current structure  and a dedicated PR should be easier and faster (and would just require to rebase this PR on the new master).

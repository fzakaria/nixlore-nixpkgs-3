From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.sqlsrv & phpPackages.pdo_sqlsrv: 5.6.0 -> 5.6.1
Date: Fri, 12 Apr 2019 12:26:46 +0000
Message-ID: <59320.c482555543@nixpkgs.nixlore.dev>
In-Reply-To: <59320@nixpkgs.nixlore.dev>
References: <59320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59320#issuecomment-482555543
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Technically it was merged to master here #56379 in 18c70f925f70f3bc801d317a48a34da723ba03f4, which was done time-wise before the branchoff happened because the branch didn't exist yet when I merged it. But it still missed the window :(

But as I see it, it's up to @lheckemann to decide since he's release manager.

From my point of view, it's a new package, it cant break anything pre-existing.

But a freeze is a freeze, and a freeze should be respected because if you start making exceptions it easily leads to more exceptions.

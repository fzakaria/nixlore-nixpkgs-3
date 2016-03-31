From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkRemovedOptionModule: add replacement argument
Date: Thu, 31 Mar 2016 09:44:22 +0000
Message-ID: <14311.c203855590@nixpkgs.nixlore.dev>
In-Reply-To: <14311@nixpkgs.nixlore.dev>
References: <14311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14311#issuecomment-203855590
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'd like to echo @domenkozar's point from https://github.com/NixOS/nixpkgs/pull/14311#issuecomment-203388401. The current patch mixes two unrelated'ish changes. As it is, it's impossible to cherry-pick the NixOS extension to `release-16.03` without cherry-picking the deprecation of the agent option, too. But we didn't update GnuPG in the `release-16.03` branch; the agent option still exists there.

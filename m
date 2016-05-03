From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Haskell GHC 8.0.1-rc4 configuration updates
Date: Tue, 03 May 2016 11:49:20 +0000
Message-ID: <15167.c216505347@nixpkgs.nixlore.dev>
In-Reply-To: <15167@nixpkgs.nixlore.dev>
References: <15167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15167#issuecomment-216505347
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will you deem it acceptable, if I document the version which _doesn't_ have the fix (since I cannot foresee the version under which upstream's master is going to be released)?

Yes, that would be fine. That's what I do, too: I add a comment saying "version X.Y doesn't work" etc. Then it's easier to tell whether an update has happened since the time the override was released.

Generally speaking, though, I virtually never pull in things from git unless there is a _major_ reason to do so. I've found that  it's usually easier to lobby upstream to make a release. Oftentimes, they are quite happy to do that.

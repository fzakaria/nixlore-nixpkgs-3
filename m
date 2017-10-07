From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] glusterfs: Glusterfs 3.12 and service cherry-picks
Date: Sat, 07 Oct 2017 12:30:42 +0000
Message-ID: <29952.c334931835@nixpkgs.nixlore.dev>
In-Reply-To: <29952@nixpkgs.nixlore.dev>
References: <29952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29952#issuecomment-334931835
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'd be happy to maintain gluster for a while.

I have a gluster deployment based on the current `release-*` stable channel for which I care that it doesn't break, and I maintain [nixops-gluster-example](https://github.com/nh2/nixops-gluster-example) with which changes to package + service, as well as version upgrades, can be publicly tested.

So far I know only of @bachp as another NixOS user of gluster, so I've CC'd him in the past so that he can review/test changes to be made. It would be nice to know if there are other users who depend on gluster so that those can be CC'd too.

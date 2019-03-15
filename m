From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parlatype: init at version 1.6-beta
Date: Fri, 15 Mar 2019 13:24:47 +0000
Message-ID: <57593.c473284440@nixpkgs.nixlore.dev>
In-Reply-To: <57593@nixpkgs.nixlore.dev>
References: <57593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57593#issuecomment-473284440
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * submit this package to the unstable channel instead

Merges to the `master` branch are what ends up in the unstable channel after they are built by Hydra.

If we already had parlatype in nixpkgs, I would say wait until April for the stable release, but since we don't have it packaged, it seems like the most value we can get out of our work would be to merge this and then do a separate PR to update to the stable version in April.

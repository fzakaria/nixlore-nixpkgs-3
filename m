From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: update CRAN package set
Date: Thu, 13 Dec 2018 17:00:46 +0000
Message-ID: <51916.c447043766@nixpkgs.nixlore.dev>
In-Reply-To: <51916@nixpkgs.nixlore.dev>
References: <51916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51916#issuecomment-447043766
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. We used to build `rPackages` but had to disable that a while ago because the sheer number of packages overloaded Hydra's evaluator. It's possible that problem would still exist today, but I am not in a position to tell with any authority. We could probably build a subset without any problems ... but that poses the question of what that subset would be? Who defines that?

Personally, I don't feel stronly about any of this, to be honest. I compile my R packages locally and it seems to be no big deal. Maybe I'm just lucky with my choice of dependencies, though. Who knows.

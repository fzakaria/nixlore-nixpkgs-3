From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 7.4.2 -> 8.0.5
Date: Fri, 04 Dec 2015 13:03:09 +0000
Message-ID: <10535.c161962353@nixpkgs.nixlore.dev>
In-Reply-To: <10535@nixpkgs.nixlore.dev>
References: <10535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10535#issuecomment-161962353
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old version (7.4.2) fails to install, one of the dependency is broken (therubyracer). I don't even know if anyone currently runs the gitlab server currently in the repo, given it's uninstallable right now... As such, I can't test "updating".

The current version, freshly installed, works perfectly well on my end.

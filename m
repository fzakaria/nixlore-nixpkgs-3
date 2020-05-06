From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Wed, 06 May 2020 00:31:50 +0000
Message-ID: <84232.c624379109@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-624379109
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quassel situation isn't very nice: both core and client seem to work when updated to latest git commit, but that's _technically_ not a stable release, so probably wiser to kick it back to Qt5.12 until next release? Not sure how we would be supposed to remember to pull it back to the future once it's officially updated...

Other than that, I'm here because of qutebrowser, but something about QtWebEngine appears not to agree with my machine, so that I can't test. My desktop is at the moment rebuilding without QtWebEngine, which means I'll accidentally test some of https://github.com/NixOS/nixpkgs/pull/84542 too.

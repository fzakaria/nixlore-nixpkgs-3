From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.2.19 -> 0.2.20 (mpris enabled)
Date: Mon, 11 Nov 2019 08:15:53 +0000
Message-ID: <73042.c552338316@nixpkgs.nixlore.dev>
In-Reply-To: <73042@nixpkgs.nixlore.dev>
References: <73042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73042#issuecomment-552338316
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After clearing the cache I cannot reproduce the cache problem (see https://github.com/Spotifyd/spotifyd/issues/433 for more details). Upstream will not fix the problem unless it happens more often. I guess we will have to accept that this version bump might break the spotifyd service? I would still need to see the DBUS without X11 problem solved before approving this pull request, though.

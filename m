From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 52.9.1 -> 60.0
Date: Sat, 11 Aug 2018 14:36:20 +0000
Message-ID: <44603.c412279005@nixpkgs.nixlore.dev>
In-Reply-To: <44603@nixpkgs.nixlore.dev>
References: <44603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44603#issuecomment-412279005
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @samueldr why do you think this should be backported?

The [current set of general guidelines for backports](https://gist.github.com/grahamc/c60578c6e6928043d29a427361634df6#what-to-backport) list thunderbird specifically. This also would be subject to the "Extremely security-sensitive software" (imho) even if it wasn't named.

Though, as @vcunat seems to have found, it looks like this isn't (yet) an upgrade to version 52. It can then probably wait until it becomes one (as stated by upstream).

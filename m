From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cadence doesn't see jack
Date: Wed, 26 Feb 2020 19:33:00 +0000
Message-ID: <55574.c591603285@nixpkgs.nixlore.dev>
In-Reply-To: <55574@nixpkgs.nixlore.dev>
References: <55574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55574#issuecomment-591603285
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll add that, with this change, cadence *is* definitely able to communicate with the jack server. However, cadence is essentially a launcher.  @bignaux likely *did* fix cadence, but the individual apps that it launches within the pkg remain broken. In particular, catia still seems to be broken.

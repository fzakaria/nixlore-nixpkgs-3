From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmrender-resurrect: cc96ede -> 0.0.8
Date: Sat, 16 Nov 2019 19:18:48 +0000
Message-ID: <71474.r317984776@nixpkgs.nixlore.dev>
In-Reply-To: <71474@nixpkgs.nixlore.dev>
References: <71474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71474#pullrequestreview-317984776
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You can replace autoconf+automake with `autoreconfHook` in `nativeBuildInputs` too.

Then the explicit definitions of `preConfigurePhases` and `autoconfPhase` aren't needed anymore.

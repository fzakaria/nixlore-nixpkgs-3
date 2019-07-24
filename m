From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Wed, 24 Jul 2019 14:27:09 +0000
Message-ID: <57608.c514655284@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#issuecomment-514655284
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I'm not sure this refactor is still the right approach after the `meson` builder was changed to enable feature auto-detection. I think this can be simplified considerably now.~
Nevermind, it seems the auto-detection is synonymous with enabling everything. It complains about missing dependencies.

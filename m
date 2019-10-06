From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcerf: 1.5 -> 1.13
Date: Sun, 06 Oct 2019 19:28:33 +0000
Message-ID: <69218.c538779555@nixpkgs.nixlore.dev>
In-Reply-To: <69218@nixpkgs.nixlore.dev>
References: <69218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69218#issuecomment-538779555
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching the superfluous `v` on version.  It seems to build fine for me on Linux NixOS with sandboxing; are you on Darwin?

I'm re-running `nix-review` to see, and I also rebased it onto the lastest master with your suggested change.

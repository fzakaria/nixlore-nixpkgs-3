From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-bridge: init at 2017-03-28
Date: Wed, 30 Aug 2017 16:41:35 +0000
Message-ID: <28738.c326049033@nixpkgs.nixlore.dev>
In-Reply-To: <28738@nixpkgs.nixlore.dev>
References: <28738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28738#issuecomment-326049033
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened this PR because I always try to contribute the Nix expressions I built back to the ecosystem if possible.
My current approach is unfortunately quite crappy (simple `nix-build --out-link`), however I wanted to try building something based on a FHS environment as it's possible to modify the home dir of weechat (default to `~/.weechat`) which contains the plugins, but needs to be writable.

If I manage to build something usable, I'll submit another PR :-)

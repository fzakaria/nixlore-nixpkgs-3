From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmux: rename extraTmuxConf to extraConfig
Date: Fri, 14 Feb 2020 04:51:50 +0000
Message-ID: <80088.c586097059@nixpkgs.nixlore.dev>
In-Reply-To: <80088@nixpkgs.nixlore.dev>
References: <80088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80088#issuecomment-586097059
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Thanks for contributing to Nixpkgs.

Sorry to be the bearer of bad news. We don't usually backport such changes once the release has gone stable. We've certainly not backported such changes late in the stable period of a release.

What's backported, generally, are non-breaking (often caled 'minor') software updates, and security sensitive updates.

I'm closing this, if you, anyone pinged, or the maintainers of 19.09 (@lheckemann @disassembler) feel this should not have been closed, please reopen.

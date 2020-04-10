From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Fri, 10 Apr 2020 16:04:33 +0000
Message-ID: <83909.c612097278@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-612097278
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you send a PR with just the `lib/` and `nixos/` subdirs, I can review and merge that; then we're down to just the huge `pkgs/` subdir (which the bot is slowly reducing in scope, at least).  For `pkgs`, we have OfBorg telling us that it's 0 rebuilds, at least.

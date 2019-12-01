From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda-git: 2019-05-03 -> 2019-11-22
Date: Sun, 01 Dec 2019 00:14:25 +0000
Message-ID: <74064.c560032568@nixpkgs.nixlore.dev>
In-Reply-To: <74064@nixpkgs.nixlore.dev>
References: <74064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74064#issuecomment-560032568
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mnacamura I tried changing the language with the tiles build, it works fine.

Haven't had a chance to try it without tiles yet, got `nix-env -f . -iE 'p: (p {}).cataclysm-dda-git.override { tiles = false; }'` queued up, is that what you mean regarding the "console build"?

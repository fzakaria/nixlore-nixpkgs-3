From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin: update to 10.4.1, port test to python
Date: Fri, 08 Nov 2019 22:10:27 +0000
Message-ID: <73064.c552009177@nixpkgs.nixlore.dev>
In-Reply-To: <73064@nixpkgs.nixlore.dev>
References: <73064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73064#issuecomment-552009177
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not feeling very well with adding that migration code, and keeping it around forever. It might also have undesired side effects.

I'd prefer adding a nixos release note mentioning the jellyfin upgrade, and asking people to update their config, with a link to the upstream changelog.

From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd: add wget
Date: Mon, 13 Jan 2014 19:01:36 +0000
Message-ID: <1491.c32199485@nixpkgs.nixlore.dev>
In-Reply-To: <1491@nixpkgs.nixlore.dev>
References: <1491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1491#issuecomment-32199485
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-store -qR  /nix/store/5dmrca1pm536hn42qp6j4gw2sy1f0ww5-subversion-1.7.14|xargs du -shc` is 285MB total

`nix-store -qR  /nix/store/rgs7fr1knh4m7mqw91ylgw169m4nalbh-git-1.8.5.2/|xargs du -shc` is 406MB total

right.

From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bedup, a deduplcation program for btrfs.
Date: Mon, 21 Apr 2014 08:14:36 +0000
Message-ID: <2339.c40922635@nixpkgs.nixlore.dev>
In-Reply-To: <2339@nixpkgs.nixlore.dev>
References: <2339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2339#issuecomment-40922635
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have `pythonPackages.bedup`. We should add it to `all-packages.nix`, since it's an application and not a module python.

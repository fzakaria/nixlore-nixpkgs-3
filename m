From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python37Packages.zc_lockfile: 1.3.0 -> 1.4
Date: Sun, 30 Dec 2018 14:57:02 +0000
Message-ID: <52782.c450565986@nixpkgs.nixlore.dev>
In-Reply-To: <52782@nixpkgs.nixlore.dev>
References: <52782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52782#issuecomment-450565986
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build mnemosyne vulnix python2Packages.zc_lockfile python37Packages.zodb python27Packages.zodb

Ignoring `python37Packages.zerobin` because it's already broken https://hydra.nixos.org/build/86429018 because of `clize`. Think I can fix that quick anyway.

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Wed, 21 Mar 2018 07:05:23 +0000
Message-ID: <33903.c374848875@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#issuecomment-374848875
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think I fixed almost all packages, I can't compile some of the xen packages but it's not related to my changes. I am thinking of rebasing then cleaning up. nixos-unstable is > 15 days so I am enclined to rebase on master but I am afraid I'll need to compile even more packages. How should I structure the commits ? per package-change ? or should I squash everything ?

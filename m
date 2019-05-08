From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages: Set pythonPackages attr in pythonPackages scope
Date: Wed, 08 May 2019 21:54:35 +0000
Message-ID: <61139.c490664989@nixpkgs.nixlore.dev>
In-Reply-To: <61139@nixpkgs.nixlore.dev>
References: <61139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61139#issuecomment-490664989
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In python-packages.nix we state that functions that are called need to explicitly state their > > dependencies, and not be pythonPackages, so the pråoblem should not occur. Did you encounter this in Nixpkgs or in any of your own expressions? In any case, there's no harm in setting this so I'm fine with it.

Plenty of expressions are using `pythonPackages`. See the example.

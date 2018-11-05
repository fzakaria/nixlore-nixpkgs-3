From: "GallagherCommaJack" <GallagherCommaJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: new version of base-compat breaks cryptol build
Date: Mon, 05 Nov 2018 20:59:20 +0000
Message-ID: <49804.c436032563@nixpkgs.nixlore.dev>
In-Reply-To: <49804@nixpkgs.nixlore.dev>
References: <49804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49804#issuecomment-436032563
X-GitHub-Login: GallagherCommaJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible solutions:
1) add alternate base-compat package to nixpkgs, make cryptol package override with alternate version
2) make cryptol package use github instead of hackage
3) wait for cryptol 2.7 to hit hackage (by which point a different dependency might be too new)

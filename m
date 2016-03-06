From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Sun, 06 Mar 2016 08:37:41 +0000
Message-ID: <7446.c192830798@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-192830798
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree with @vcunat that everything can be done with `packageOverrides` and the default override functionality right now, so no reason to add boilerplate to the already gigantic all-packages.nix (also one that is entirely conventional!).

Fabian Schmitthenner has recently posted a WIP of displaying existing optional package options on the package site, which is a solution to the discovery problem, see http://lists.science.uu.nl/pipermail/nix-dev/2016-February/019792.html

I suggest we close this.

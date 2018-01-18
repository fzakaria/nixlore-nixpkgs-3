From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytestrunner: 2.6.2 -> 3.0
Date: Thu, 18 Jan 2018 00:22:53 +0000
Message-ID: <33977.c358495306@nixpkgs.nixlore.dev>
In-Reply-To: <33977@nixpkgs.nixlore.dev>
References: <33977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33977#issuecomment-358495306
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review wip --against master` seems to be fine.

Just try building `progressbar2` without the `pytestrunner` dependency. It should print errors about network access.
Or write your own derivation that accesses network in the `buildPhase` and try to build it.

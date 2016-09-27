From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-unifi: init at 1.2.5
Date: Tue, 27 Sep 2016 06:40:42 +0000
Message-ID: <19001.c249779420@nixpkgs.nixlore.dev>
In-Reply-To: <19001@nixpkgs.nixlore.dev>
References: <19001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19001#issuecomment-249779420
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests need to be fixed.

@peterhoeg , please test before opening a PR whether the package builds and runs the tests on all supported platforms. 

> Tested compilation of all pkgs that depend on this change using nix-shell -p nox --run "nox-review wip"

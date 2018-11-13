From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security Update: pythonPackages.moinmoin: 1.9.9 -> 1.9.10
Date: Tue, 13 Nov 2018 13:14:26 +0000
Message-ID: <48589.c438261298@nixpkgs.nixlore.dev>
In-Reply-To: <48589@nixpkgs.nixlore.dev>
References: <48589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48589#issuecomment-438261298
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, one month later, my local `nix-build nixpkgs/nixos -A pkgs.pythonPackages.moinmoin` still runs 0 tests, but at least GrahamcOfBorg now agrees with my local machine.

Still no idea why the tests are not executed though, even inserting a manual `doCheck = true;` makes no difference.

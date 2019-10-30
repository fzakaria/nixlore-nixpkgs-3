From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.{elm-test,elm-analyse}: elm 0.19.1 updates
Date: Wed, 30 Oct 2019 11:22:02 +0000
Message-ID: <71693.c547854357@nixpkgs.nixlore.dev>
In-Reply-To: <71693@nixpkgs.nixlore.dev>
References: <71693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71693#issuecomment-547854357
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@valberg more likely you're using channel in which there is still old version. As I said above elm-verify-examples is still depending and using old version of elm test so the place you refer to is its dependecy I belive. This is a new elm-test https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/elm/packages/node-packages.nix#L5141-L5148.

Make sure it's available in channel you're using https://github.com/NixOS/nixpkgs-channels

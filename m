From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.bees: port to python
Date: Sun, 24 Nov 2019 10:35:59 +0000
Message-ID: <74001.c557876151@nixpkgs.nixlore.dev>
In-Reply-To: <74001@nixpkgs.nixlore.dev>
References: <74001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74001#issuecomment-557876151
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also need to add `bees` to `all-tests.nix`.
And possible reference the test in the packages `passthru`
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/bees/default.nix

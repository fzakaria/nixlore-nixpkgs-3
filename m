From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak cachix, hnix, hnix-store-remote
Date: Sat, 07 Sep 2019 17:17:38 +0000
Message-ID: <68272.c529127377@nixpkgs.nixlore.dev>
In-Reply-To: <68272@nixpkgs.nixlore.dev>
References: <68272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68272#issuecomment-529127377
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you are right, I should get some sleep :) How do you test then ? I wish we could run an update from nixpkgs without setting up another repo (see https://github.com/NixOS/nixpkgs/pull/62105), otherwise it makes contributing harder. And nix-review doesn't work since it doesn't detect a change.
It's possible something interfered in my end results, since I have a few things in the overlay but I was using this PR with nix 2.2.2 and my overlay.

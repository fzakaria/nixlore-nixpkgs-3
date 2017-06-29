From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages: use older version of apply-refact with ghc-8.0.x
Date: Thu, 29 Jun 2017 16:51:00 +0000
Message-ID: <26896.c312026480@nixpkgs.nixlore.dev>
In-Reply-To: <26896@nixpkgs.nixlore.dev>
References: <26896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26896#issuecomment-312026480
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates are run by a cron job that executes the following script: https://github.com/NixOS/cabal2nix/blob/master/update-nixpkgs.sh.

Nixpkgs will switch to GHC 8.2.x when LTS 9.x comes out. Nobody knows when that will be. Experience suggests that the switch happens some 3-4 months after the compiler itself has been released.

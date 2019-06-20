From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set taffybar version for now
Date: Thu, 20 Jun 2019 09:10:24 +0000
Message-ID: <63558.c503946123@nixpkgs.nixlore.dev>
In-Reply-To: <63558@nixpkgs.nixlore.dev>
References: <63558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63558#issuecomment-503946123
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't really sure how to test this since I think something needs to get executed to regenerate hackage-packages.

You'll have to run `hackage2nix` to re-generate that file. The script https://github.com/NixOS/cabal2nix/blob/master/update-nixpkgs.sh should get you started; that is the script I'm running via cron every night for the automatic updates in `haskell-updates`.

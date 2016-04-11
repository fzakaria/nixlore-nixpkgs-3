From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haste-compiler: fix so that it now builds and runs
Date: Mon, 11 Apr 2016 15:50:56 +0000
Message-ID: <14581.c208414199@nixpkgs.nixlore.dev>
In-Reply-To: <14581@nixpkgs.nixlore.dev>
References: <14581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14581#issuecomment-208414199
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from Hydra: http://hydra.cryp.to/jobset/nixpkgs/haskell-updates#tabs-errors. I suppose that just building `haskell.packages.lts.haste-compiler` should do the trick, though.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix idris gcc builds on darwin and disable broken package
Date: Sun, 09 Sep 2018 03:33:46 +0000
Message-ID: <46410.c419688329@nixpkgs.nixlore.dev>
In-Reply-To: <46410@nixpkgs.nixlore.dev>
References: <46410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46410#issuecomment-419688329
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above failure with `idrisPackages.config` seems to disappear from time to time, see also [the hydra job](https://hydra.nixos.org/job/nixpkgs/trunk/idrisPackages.config.x86_64-darwin). I'll investigate this later. I just built it for this PR to show that a couple other idris packages still work.

Edit: Seems that this change did indeed break the build of `config`. I'll build all idris packages on my local mac to see if this change did any other harm.

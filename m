From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 10 Sep 2018 07:01:46 +0000
Message-ID: <46453.c419809174@nixpkgs.nixlore.dev>
In-Reply-To: <46453@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#issuecomment-419809174
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work! 

Now I wonder, can't we use `shellFor` to implement `env` in the `generic-builder.nix`?

Not that that's a prerequisite for merging this PR. I think we should merge this now and see how to [DRY](https://en.m.wikipedia.org/wiki/Don%27t_repeat_yourself) it later.

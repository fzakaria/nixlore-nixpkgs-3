From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 21:42:09 +0000
Message-ID: <46453.c422181535@nixpkgs.nixlore.dev>
In-Reply-To: <46453@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#issuecomment-422181535
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, fixed conflicts, and now using `self.shellFor` instead of `extensible-self`, works better.

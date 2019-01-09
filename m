From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.genvalidity-hspec: don't run tests
Date: Wed, 09 Jan 2019 08:21:58 +0000
Message-ID: <53682.c452610328@nixpkgs.nixlore.dev>
In-Reply-To: <53682@nixpkgs.nixlore.dev>
References: <53682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53682#issuecomment-452610328
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NorfairKing Thanks for the update! I'll go ahead and close this PR then.

If you release a new version of `genvalidity-hspec` to Hackage, it should automatically be pulled into nixpkgs the next time the Hackage packages are updated.  This generally happens once a week.  So `genvalidity-hspec` should be able to be compiled then.

From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktags: remove bin/test
Date: Thu, 08 Sep 2016 18:22:06 +0000
Message-ID: <18403.c245691259@nixpkgs.nixlore.dev>
In-Reply-To: <18403@nixpkgs.nixlore.dev>
References: <18403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18403#issuecomment-245691259
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin FYI: https://github.com/NixOS/nixpkgs/commit/5fae046771a5166430669816a88f7c27dfbecf88 Looks like this was done with darcs to prevent the haskell dependencies from ending up in the `propagatedBuildInputs` because it's just a binary.

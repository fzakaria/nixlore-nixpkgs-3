From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/urxvtd: remove socket activation
Date: Wed, 28 Nov 2018 15:49:20 +0000
Message-ID: <51043.c442495756@nixpkgs.nixlore.dev>
In-Reply-To: <51043@nixpkgs.nixlore.dev>
References: <51043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51043#issuecomment-442495756
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fishyfriend Nice catch, thank you! Could you consider opening a backport PR with a cherry-pick of this PR's commit against `release-18.09`? The problem appears to be present there too.

The procedure for cherry-picking is `git cherry-pick -x [your commit]`, so that the reference to the cherry-picked commit is kept in the new commit.

From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #17145 from kalhauge/haskell_darwin_dyld"
Date: Thu, 17 Nov 2016 14:30:49 +0000
Message-ID: <20494.c261260782@nixpkgs.nixlore.dev>
In-Reply-To: <20494@nixpkgs.nixlore.dev>
References: <20494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20494#issuecomment-261260782
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, tests pass, please review. Will merge in a few days if no objections.

@ryantrinkle In the mean time if you don't want to build off of staging you can just apply this on master with `git revert --no-commit b89fa5fd5cc3e7d27fb87bc792fe0d6553aec28d -m 1`

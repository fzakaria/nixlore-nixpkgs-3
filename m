From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: change fetchCargoTarball default to opt-out
Date: Fri, 14 Feb 2020 02:04:16 +0000
Message-ID: <79978.c586061995@nixpkgs.nixlore.dev>
In-Reply-To: <79978@nixpkgs.nixlore.dev>
References: <79978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79978#issuecomment-586061995
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a `git fetch; git reset --hard origin/master`, re-applied the diff generator, and pushed to PR.  As before, no manual changes and no expected hash changes/rebuilds.

I also re-ran the `fix-rust-p2-check.sh` script posted above and verified there are still no rebuilds on the ~20 Rust packages I'm spot-checking.

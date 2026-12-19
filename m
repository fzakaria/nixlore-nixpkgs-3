From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.easy-file: fix build
Date: Sat, 19 Dec 2026 18:47:14 +0000
Message-ID: <604331.c7872738039@nixpkgs.nixlore.dev>
In-Reply-To: <604331@nixpkgs.nixlore.dev>
References: <604331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604331#issuecomment-7872738039
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219184714.7polizTzWDHB--hW4X2pZk_fSYwmedeQdKeJd8EqeLU@z>

Created the PR for visibility, but will merge due to the big number of rebuilds which are currently stuck on this.

Edit: Scratch that, hydra is not affected and was able to build this fine. This only broke for me locally, so no need to rush it.

Edit2: No idea why, but I can't remove the PR from the queue... so "merge" it is, I guess....

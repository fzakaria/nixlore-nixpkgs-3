From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktags: remove dontCheck
Date: Fri, 12 Oct 2018 12:57:32 +0000
Message-ID: <47111.c429316352@nixpkgs.nixlore.dev>
In-Reply-To: <47111@nixpkgs.nixlore.dev>
References: <47111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47111#issuecomment-429316352
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will build fine with current haskell-updates, for reference, assuming your upstream is named upstream, this is how to update this branch:
```bash
git fetch upstream
git reset --hard upstream/haskell-updates
git cherry-pick 231a2b3eba214d037538e2eccd367f3cc1fbfe47
```

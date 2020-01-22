From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_7,clang_8,clang_9: fix compilation of HIP-code
Date: Wed, 22 Jan 2020 17:46:35 +0000
Message-ID: <78308.c577304179@nixpkgs.nixlore.dev>
In-Reply-To: <78308@nixpkgs.nixlore.dev>
References: <78308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78308#issuecomment-577304179
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to not include a fix needed to get the patches work with the downloaded source instead of the llvm-project repository.
=> Updated commit with appropriate paths. Now the tested code is in the commit, sorry for the noise.

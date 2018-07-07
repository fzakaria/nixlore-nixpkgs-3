From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell: Split boot libraries into individual outputs (take 2)
Date: Sat, 07 Jul 2018 09:30:54 +0000
Message-ID: <43070.r135199227@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070#pullrequestreview-135199227
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ghc is the wrong place to fix https://github.com/NixOS/nixpkgs/issues/42069. The issue is caused by incorrect code in the generic builder and it ought to be fixed *there*, not in the compiler.

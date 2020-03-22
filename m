From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Sun, 22 Mar 2020 21:57:05 +0000
Message-ID: <80355.r379051624@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#pullrequestreview-379051624
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK. Let's live with the kludge. I don't like it, but I can't suggest an alternative implementation either, so I reckon I shouldn't be standing in the way.

@domenkozar has done his usual job of merging these changes already via https://github.com/NixOS/nixpkgs/pull/83164/commits/8c0668537494c09e5850fbf887b6ab52b99888b3 without waiting for me to approve, so I guess we can close this PR since the change is now part of https://github.com/NixOS/nixpkgs/pull/83164 and will be merged into `master` next Friday.

Reviewed-by: peti <peti@users.noreply.github.com>

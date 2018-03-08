From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell: Added haskellPackages.shellFor
Date: Thu, 08 Mar 2018 22:25:17 +0000
Message-ID: <36393.c371645807@nixpkgs.nixlore.dev>
In-Reply-To: <36393@nixpkgs.nixlore.dev>
References: <36393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36393#issuecomment-371645807
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The is a super useful thing to have, thanks @ElvishJerricco!

2. @shlevy I thought you already wrote something like this?

3. I'm worried about correctness. If the list is `[ p1 p2 ..]`, and `p1` depends on `a` (not in the list) which depends on `p2`, then `a` shouldn't be built either.

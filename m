From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: Support installing internal libs.
Date: Sat, 23 Dec 2017 14:40:32 +0000
Message-ID: <32993.c353729450@nixpkgs.nixlore.dev>
In-Reply-To: <32993@nixpkgs.nixlore.dev>
References: <32993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32993#issuecomment-353729450
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK was able to fully build ghc-ide-engine, including `haddock-library_1_4_4` with its internal libraries, on top of this PR.

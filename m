From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Refactor Agda build support
Date: Sat, 09 May 2015 08:40:00 +0000
Message-ID: <7769.c100448886@nixpkgs.nixlore.dev>
In-Reply-To: <7769@nixpkgs.nixlore.dev>
References: <7769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7769#issuecomment-100448886
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, extras are handled more sanely now. And downstream can use them too (e.g. `nix-env -p myAgdaLib.agdaWrapper`). I'll need to check which specific libraries will need the wrapper or `AGDA_LIBRARY_PATH`, but I think the architecture here is pretty good. We could even add a `latex` derivation to extras too, speaking of that.

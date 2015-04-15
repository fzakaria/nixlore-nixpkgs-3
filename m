From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Leksah
Date: Wed, 15 Apr 2015 12:10:21 +0000
Message-ID: <7063.c93362128@nixpkgs.nixlore.dev>
In-Reply-To: <7063@nixpkgs.nixlore.dev>
References: <7063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7063#issuecomment-93362128
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, Good, will do.
@pSub Strange, looks like leksah also needs `cabal-install` in his PATH. I can add it to the wrapper later this evening -- if you want it earlier, please add it to the package list (https://github.com/NixOS/nixpkgs/commit/77a153a6552f08766d7d3b2747e5c70ca3b99879#diff-9f5c5eb55340204046efa603d4b32c25R4) and push the patch.
EDIT: mystery solved, I have `cabal-install` installed via `nix-env`.

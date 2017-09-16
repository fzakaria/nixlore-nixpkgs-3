From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "haskell infra, ghc: Slight cleanup"
Date: Sat, 16 Sep 2017 00:56:26 +0000
Message-ID: <29430.c329934110@nixpkgs.nixlore.dev>
In-Reply-To: <29430@nixpkgs.nixlore.dev>
References: <29430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29430#issuecomment-329934110
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could reopen now and wait for your review, but I think it would be most productive to find some time to meet and go over the changes in real time.

I'm happy to separate the cross infra from purely cosmetic refactors (indeed that was mostly done along the lines of commit 1 vs 2, but it could be separate PRs). Due note in some cases the cosmetic ones were to paper over pointless differences between different GHC versions' nix files.

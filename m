From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 05 Sep 2020 22:57:16 +0000
Message-ID: <86699.c687673481@nixpkgs.nixlore.dev>
In-Reply-To: <86699@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#issuecomment-687673481
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I answered your first question. Regarding the other points:

* I think fixing stuff in nixpkgs is not very hard per-se and these scripts in my opinion would only change the difficulty slightly. I think the main issue is a lack of documentation.
Just contact us/open an issue/start a WIP PR, we are glad to help you and it's actually not that hard.

* Re pinning versions: This PR is not about pinning versions of individual packages. We in general don‘t just run the latest of everything but we use the last stable stackage snapshot in general. On the other hand pulling new versions from hackage (for everything not in stackage and for packages in stackage if you use the explicitly versioned package name) every night. Is one of the great appeals of nixpkgs and I wouldn‘t want to miss it. I don‘t see the disadvantages either. If people don‘t want that at all, they can just use nixpkgs-stable.

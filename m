From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build of haskell.packages.ghc822.tensorflow
Date: Sat, 21 Jul 2018 10:46:17 +0000
Message-ID: <43867.c406787345@nixpkgs.nixlore.dev>
In-Reply-To: <43867@nixpkgs.nixlore.dev>
References: <43867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43867#issuecomment-406787345
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe tensorflow failed to build on GHC-8.4. However that was with the last published version on Hackage. I had to switch to HEAD to get the package to build on GHC-8.2. I didn't try building HEAD with GHC-8 4. I will do some more tests and see if my overrides can be generalized to configuration-common.nix.

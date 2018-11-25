From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcHEAD seems to depend on ghc802 which is no longer in nixpkgs
Date: Sun, 25 Nov 2018 22:36:44 +0000
Message-ID: <51042.c441480202@nixpkgs.nixlore.dev>
In-Reply-To: <51042@nixpkgs.nixlore.dev>
References: <51042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51042#issuecomment-441480202
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Upstream bug](https://github.com/peti/jailbreak-cabal/issues/13) looks like it's been fixed, so we should be good to just revert d13f7c54e30b5eb9e90f226d2a947f66a0ce1b38, which introduced that old GHC reference.

From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Sun, 10 Mar 2019 11:27:53 +0000
Message-ID: <57123.c471279380@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-471279380
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Yes, that's a possible solution :)

But in the meantime I was thinking that maybe it would make sense to make `haskellPackageOverrides` into the default for `haskell.packageOverrides`. E.g. suppose you want to override several `ghc` versions at the same time.

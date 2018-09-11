From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: add callCabal2nixWithOptions.
Date: Tue, 11 Sep 2018 07:02:13 +0000
Message-ID: <44424.c420169221@nixpkgs.nixlore.dev>
In-Reply-To: <44424@nixpkgs.nixlore.dev>
References: <44424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44424#issuecomment-420169221
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb I think all `callSomething` functions in Nix use multiple arguments instead of taking a set. I don't want to be inconsistent here. I've bitten the bullet and merged this.

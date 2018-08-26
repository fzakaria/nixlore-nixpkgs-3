From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fix gi vte haskell pkg
Date: Sun, 26 Aug 2018 17:38:03 +0000
Message-ID: <44529.c416055551@nixpkgs.nixlore.dev>
In-Reply-To: <44529@nixpkgs.nixlore.dev>
References: <44529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44529#issuecomment-416055551
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure of the timing that this PR should be merged in. I think it would probably be best if it was merged in after hackage2nix was run with NixOS/cabal2nix#368. 

I think it's best to base this PR on the `haskell-updates` branch. Then it will be merged to master the next time `hackage2nix` runs.

(In case you don't know how to change the base of this PR: press on the "edit" button besides the PR title and use the "base" combobox)

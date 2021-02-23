From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: to-do list of potentially out-dated overrides
Date: Tue, 23 Feb 2021 08:52:44 +0000
Message-ID: <86500.c784013706@nixpkgs.nixlore.dev>
In-Reply-To: <86500@nixpkgs.nixlore.dev>
References: <86500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86500#issuecomment-784013706
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stackage: `hnix-store-core`, which is in Nightly & LTS:

 `juhp` in https://github.com/commercialhaskell/stackage/issues/5872#issuecomment-783303809 
> I have blocked the package now.
> If you need action for LTS please open a separate issue for that as mentioned.

So the situation is changed for the package and for the `hnix` stack. Over time it would go through the proper process of a graceful removal, and `hnix` infrastructure would scale back to Hackage. So all of our "guilty as charged" overrides would be cleaned over the nearest time.

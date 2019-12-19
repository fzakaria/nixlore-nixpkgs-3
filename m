From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.dhall_1_28_0 and spago
Date: Thu, 19 Dec 2019 22:13:46 +0000
Message-ID: <75931.r334966730@nixpkgs.nixlore.dev>
In-Reply-To: <75931@nixpkgs.nixlore.dev>
References: <75931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75931#pullrequestreview-334966730
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found two places that should be `self` instead of `super` (so that they can be further overridden).

Beyond that and adding a comment for the reason of the patch, this change looks good to me.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell builder: Use $abi/$libname as --libsubdir
Date: Thu, 19 Jul 2018 12:12:28 +0000
Message-ID: <42224.r138642310@nixpkgs.nixlore.dev>
In-Reply-To: <42224@nixpkgs.nixlore.dev>
References: <42224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42224#pullrequestreview-138642310
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am basically in favor of this change. Before we merge, however, I would like to see a clear indication that the resulting packages *work*, particularly when used with `ghcWithPackages` and `ghcWithHoogle` because this path change has the potential to break assumptions in other code.

In other words, this change needs testing before it can go forward.

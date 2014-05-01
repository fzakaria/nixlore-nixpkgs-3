From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-fay haskell-fayBase
Date: Thu, 01 May 2014 12:28:29 +0000
Message-ID: <2294.c41905932@nixpkgs.nixlore.dev>
In-Reply-To: <2294@nixpkgs.nixlore.dev>
References: <2294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2294#issuecomment-41905932
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so if `ghc-pkg describe fay-base` knows the proper path, then fay will find it? Did I without further help get that right?

In that case, we can modify the `fay`expression so that it makes sure `fay-base` is visible to ghc-pkg. that should remedy the issue then.

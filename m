From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 10 Oct 2019 16:49:58 +0000
Message-ID: <43795.c540675357@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-540675357
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:

* **The static-haskell-nix project and me will be at [NixCon 2019](https://2019.nixcon.org/).**
  * @domenkozar and me will likely try to work on bringing it into `nixpkgs`, or at least set up CI tracking of nixpkgs `master` so that development is easy. **Join us if you want to help!**
  * If you want your Haskell project built statically but couldn't be bothered to try it yet, join us as well.
* A workaround for using `stack2nix` Stackage `lts-14.*` is [no longer necessary](https://github.com/nh2/static-haskell-nix/pull/54) (`stack2nix` [upstream PR](https://github.com/input-output-hk/stack2nix/pull/172)).

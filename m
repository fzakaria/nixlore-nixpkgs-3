From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sat, 15 Jun 2024 23:07:07 +0000
Message-ID: <43795.c2170964762@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-2170964762
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

* New release of [`static-haskell-nix`](https://github.com/nh2/static-haskell-nix) on top of `nixos-24.05`. See [release details](https://github.com/nh2/static-haskell-nix/releases/tag/2024-06-16).
* Main PR: https://github.com/nh2/static-haskell-nix/pull/127
  * Lots of fixes upstreamed to nixpkgs and upstream software ([list](https://github.com/nh2/static-haskell-nix/pull/127#issuecomment-2170961318))
  * Less manual overrides: Automatic setting of `dontDisableStatic`
* New binary cache
* Improved README, with open questions that need help
* Successfully builds `367` Stackage executables statically, fails on `23`.
  * That's **94% of Stackage executables!** *

---

`*` We don't aim for 100% because some need OpenGL and that's currently impossible.

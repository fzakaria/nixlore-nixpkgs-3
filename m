From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shh: mark unbroken
Date: Thu, 19 Sep 2019 10:40:57 +0000
Message-ID: <69081.c533073087@nixpkgs.nixlore.dev>
In-Reply-To: <69081@nixpkgs.nixlore.dev>
References: <69081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69081#issuecomment-533073087
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luke-clifton Could rebase this on the `haskell-updates` branch, and then change the merge location to be pointing to `haskell-updates`?

Here's a nice explanation of how to update Haskell stuff in nixpkgs:

https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968

After you do that we can merge this in.

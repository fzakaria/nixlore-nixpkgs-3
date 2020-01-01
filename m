From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.ormolu is broken
Date: Wed, 01 Jan 2020 04:12:45 +0000
Message-ID: <76638.c570019230@nixpkgs.nixlore.dev>
In-Reply-To: <76638@nixpkgs.nixlore.dev>
References: <76638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76638#issuecomment-570019230
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BrianHicks Thanks for reporting this.  We'd definitely welcome a PR fixing this.

Here is a video explaining how to mark Haskell packages as unbroken:

https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968

As for jailbreaking it, if you grep through `pkgs/development/haskell-modules/configuration-common.nix`, you will find some examples of jailbreaking packages with the `doJailbreak` function.

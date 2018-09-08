From: "fosskers" <fosskers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sat, 08 Sep 2018 23:37:55 +0000
Message-ID: <43795.c419680052@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-419680052
X-GitHub-Login: fosskers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aura is finally [on Hackage](http://hackage.haskell.org/package/aura-2.0.0). Given that it'll probably get auto-magically uploaded to Nix, will it automatically benefit from the things discussed in this issue?

At the very least, could it be added to the list of apps that need to be tested (along with `stack` and `pandoc` and friends)? The version of `aura` currently sitting in my `~/.local/bin/` is 28.1mb.

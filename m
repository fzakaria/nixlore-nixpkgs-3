From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install: missing libgmp.so
Date: Thu, 16 Mar 2017 18:14:11 +0000
Message-ID: <23953.c287145853@nixpkgs.nixlore.dev>
In-Reply-To: <23953@nixpkgs.nixlore.dev>
References: <23953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23953#issuecomment-287145853
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, `cabal` was pointing to `~/.local/bin/cabal`, about which existence I forgot.
```
$ type -a cabal
cabal is /home/user/.local/bin/cabal
cabal is /home/user/.nix-profile/bin/cabal
```
Of course it was broken after some switches and cleanups.
Thanks for help and sorry for the blunder.

From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: All boot libraries get added to pkgdb
Date: Wed, 20 Jun 2018 12:51:32 +0000
Message-ID: <42069.c398737376@nixpkgs.nixlore.dev>
In-Reply-To: <42069@nixpkgs.nixlore.dev>
References: <42069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42069#issuecomment-398737376
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angerman 

> multiple-outputs

Yes, that is what I was thinking.

> You could even take the archives/shared libs/.hi files out of ghc

I’m not sure why I would want to do this, since the paths in the config files will be pointing into the ghc output. If I take the libs and stuff into separate outputs, I’ll have to patch the config files, and I don’t see any benefits in doing so.

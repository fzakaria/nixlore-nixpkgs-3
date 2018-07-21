From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sat, 21 Jul 2018 03:23:09 +0000
Message-ID: <43795.c406767113@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406767113
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

* [x] `darcs`
  * This one was a bit [tougher](https://github.com/nh2/static-haskell-nix/blob/ac012a43a230a1a492045946140edfb66c29a953/survey/default.nix#L256-L284) because it requires system dependencies like `libcurl` which itself has [many dependencies](https://github.com/nh2/static-haskell-nix/blob/ac012a43a230a1a492045946140edfb66c29a953/survey/default.nix#L183-L219), and had to [fix](https://github.com/haskell/cabal/pull/5451) a cabal [issue](https://github.com/haskell/cabal/issues/4925) for it, but it's [working](https://github.com/nh2/static-haskell-nix/blob/ac012a43a230a1a492045946140edfb66c29a953/survey/default.nix#L334) now.

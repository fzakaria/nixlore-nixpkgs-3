From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New Haskell package: yesod-markdown
Date: Tue, 13 Jan 2015 19:07:43 +0000
Message-ID: <5679.c69799997@nixpkgs.nixlore.dev>
In-Reply-To: <5679@nixpkgs.nixlore.dev>
References: <5679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5679#issuecomment-69799997
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I stopped updating Haskell packages outside of `pkgs/development/haskell-modules` because I don't use them any more. So unless someone else picks up the task of running `hackage4nix` on that tree once in a while, those Haskell expressions will no longer be re-generated automatically, which means that you're free to edit them as you please. It's the wild west out there now. :-)

@nkaretnikov, if you feel that the license of that package is not properly specified in the Cabal file, then IMHO the best thing to do is to inform the upstream author about this issue so that he can fix his package. Ultimately, editing these files manually is not going to scale with 8000 Haskell packages out there. We have a strong interest in helping to make the Cabal files consistent (and other distributions have the same interest).

From: "alrunner4" <alrunner4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.systemFilepath test failure on OSX 10.9.4
Date: Fri, 08 Aug 2014 19:58:03 +0000
Message-ID: <3354.c51650101@nixpkgs.nixlore.dev>
In-Reply-To: <3354@nixpkgs.nixlore.dev>
References: <3354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3354#issuecomment-51650101
X-GitHub-Login: alrunner4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reported the issue here because the tests pass (though somewhat noisily) ~~when installed with cabal~~ standalone, but fail when installed with nix, which suggests to me some kind of issue with the packaging, if only test-specific. In any case, the test failure prevents the derivation from being installed.

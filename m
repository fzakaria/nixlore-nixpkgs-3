From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs isn't only compiled with setup-depends
Date: Tue, 11 Apr 2017 12:57:41 +0000
Message-ID: <24809.c293251868@nixpkgs.nixlore.dev>
In-Reply-To: <24809@nixpkgs.nixlore.dev>
References: <24809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24809#issuecomment-293251868
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You say:

> all dependencies are available when Setup.hs is compiled

Is it really that _all dependencies_ are available or is it that all _all installed packages_ are available?  And if it's the latter, isn't that just how Cabal works, and you would see this behavior on a Debian box, or a Windows box, or an OSX box?

I'm willing to believe I could be wrong, but this really just sounds like an issue that is in no way Nix specific---and if it's not really a Nix issue, isn't the better solution to get a clarification to the Cabal documentation?

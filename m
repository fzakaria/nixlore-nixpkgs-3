From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: ghcjs packages: fix ghcjs-dom-jsffi with newer Cabal
Date: Wed, 08 Mar 2017 03:56:45 +0000
Message-ID: <23615.c284939861@nixpkgs.nixlore.dev>
In-Reply-To: <23615@nixpkgs.nixlore.dev>
References: <23615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23615#issuecomment-284939861
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think that fixes it; normally you can’t simply replace `cabal`, since it’s a distribution package.

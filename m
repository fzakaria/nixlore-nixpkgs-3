From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Nonsensical paths are generated into setup-config
Date: Tue, 29 Aug 2017 14:43:04 +0000
Message-ID: <28301.c325686479@nixpkgs.nixlore.dev>
In-Reply-To: <28301@nixpkgs.nixlore.dev>
References: <28301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28301#issuecomment-325686479
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman The generic Haskell builder passes all kinds of flags to Cabal. It is not clear to me whether it passes some wrong/unnecessary flags in this case, or if it passes the right ones but Cabal does the wrong thing with them.

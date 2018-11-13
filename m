From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-opencv: fix build and #47595
Date: Tue, 13 Nov 2018 08:14:25 +0000
Message-ID: <50192.c438175084@nixpkgs.nixlore.dev>
In-Reply-To: <50192@nixpkgs.nixlore.dev>
References: <50192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50192#issuecomment-438175084
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I follow. Are you saying that the configure flags https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L354-L355 are unnecessary *today*, i.e. we could just remove them and there'd be no harm done?

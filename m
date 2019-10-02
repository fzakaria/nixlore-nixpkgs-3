From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix doesn't work anymore
Date: Wed, 02 Oct 2019 12:16:18 +0000
Message-ID: <33235.c537465238@nixpkgs.nixlore.dev>
In-Reply-To: <33235@nixpkgs.nixlore.dev>
References: <33235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33235#issuecomment-537465238
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That probably was an old version of  `cabal2nix` that didn't know how about `01-index.tar` used by `cabal-install` version 2.x.

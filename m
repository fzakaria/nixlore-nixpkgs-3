From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sun, 10 Jun 2018 20:30:54 +0000
Message-ID: <41340.c396079677@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-396079677
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@i-am-the-slime Building `stack` against a version of the `Cabal` library that has this patch https://github.com/haskell/cabal/pull/5356 should fix it.

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow nixos-rebuild (1h+) for XMonad
Date: Tue, 23 Jan 2018 23:43:51 +0000
Message-ID: <34208.c359970527@nixpkgs.nixlore.dev>
In-Reply-To: <34208@nixpkgs.nixlore.dev>
References: <34208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34208#issuecomment-359970527
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's building GHC from source and all that depends on it however I don't see any override or anything else in your configuration that should require it.
I don't know, If I were you I would try switching to 17.09 and see if it still happens.

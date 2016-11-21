From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/hoogle.nix: make an empty packages list possible
Date: Mon, 21 Nov 2016 21:26:25 +0000
Message-ID: <20619.c262072200@nixpkgs.nixlore.dev>
In-Reply-To: <20619@nixpkgs.nixlore.dev>
References: <20619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20619#issuecomment-262072200
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. I also noticed `ghc.ghc` as default value doesn’t make any sense (for one because it doesn’t even exist). Fixed.

From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: jailbreak = true; on haskore doesn't work
Date: Sat, 16 Aug 2014 11:41:59 +0000
Message-ID: <3621.c52390867@nixpkgs.nixlore.dev>
In-Reply-To: <3621@nixpkgs.nixlore.dev>
References: <3621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3621#issuecomment-52390867
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, OK, if I was looking to fix this I'm guessing it'd have to go into cabal2nix, correct? Does it simply fail to catch stuff behind flags?

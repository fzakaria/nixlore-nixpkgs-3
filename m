From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod don't recognizes local imports
Date: Sat, 18 Oct 2014 18:15:22 +0000
Message-ID: <4584.c59624150@nixpkgs.nixlore.dev>
In-Reply-To: <4584@nixpkgs.nixlore.dev>
References: <4584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4584#issuecomment-59624150
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right. I assumed this because it worked before nix-channel upgrade, and in the past I had problems with ghc-mod not viewing things (due to ghcWithPackagesOld). But it could be also an error in this version of ghc-mod. I'll check on ubuntu as soon as I get a chance.

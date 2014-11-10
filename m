From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-taffybar-ghc7.8.3-0.3.0-shared broken with glib-0.13.0.1
Date: Mon, 10 Nov 2014 00:09:56 +0000
Message-ID: <3556.c62326793@nixpkgs.nixlore.dev>
In-Reply-To: <3556@nixpkgs.nixlore.dev>
References: <3556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3556#issuecomment-62326793
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, why break a package intentionally? Isn't the great advantage of nixos that we can have any package in any version in parallel? Why not just make taffybar use glib<0.13 and keep the default glib at >=0.13? Am I missing something?

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdk-pixbuf: rename from gdk_pixbuf
Date: Tue, 23 Jul 2019 05:42:40 +0000
Message-ID: <61876.c514062290@nixpkgs.nixlore.dev>
In-Reply-To: <61876@nixpkgs.nixlore.dev>
References: <61876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61876#issuecomment-514062290
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti would it be appropriate after this is merged to manually update the haskell package set?
I think that's the way to go about this. You'd need to merge https://github.com/NixOS/cabal2nix/pull/424

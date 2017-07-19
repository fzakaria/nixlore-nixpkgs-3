From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Harden stdenv in two misc ways
Date: Wed, 19 Jul 2017 15:33:01 +0000
Message-ID: <27215.c316425388@nixpkgs.nixlore.dev>
In-Reply-To: <27215@nixpkgs.nixlore.dev>
References: <27215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27215#issuecomment-316425388
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that given all that, asking MacOS users to nix-env -A nixpkgs.bash if they wish to use nix-shell is pretty lightweight.

I strongly disagree. It feels very counter to the Nix philosophy to require manual user intervention and expect an implicit contextual dependency to be set up before really basic Nix functionality works. The reason Nix is so appealing to me (and many others I know) is that I don't have to do stuff like that to make things work, because Nix is setting up and reasoning about explicit dependencies all the way down.

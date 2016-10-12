From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 12:00:10 +0000
Message-ID: <19470.c253194334@nixpkgs.nixlore.dev>
In-Reply-To: <19470@nixpkgs.nixlore.dev>
References: <19470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470#issuecomment-253194334
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alltom all I do is a fresh install Nix from nixos.org/nix, git clone nixpkgs, then `nix-build -A somepackage` in that folder

@domenkozar it might fix that issue but probably not since I didn't explicitly try to. Having said that, I regenerated the bootstrap tools a few times with no issue, so we might get lucky. I'm going to push a new make-bootstrap-tools soon but haven't had time to do all those things yet.

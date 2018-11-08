From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-delegate: need fix for darwin build
Date: Thu, 08 Nov 2018 16:38:59 +0000
Message-ID: <49709.c437064723@nixpkgs.nixlore.dev>
In-Reply-To: <49709@nixpkgs.nixlore.dev>
References: <49709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49709#issuecomment-437064723
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates take place by running https://github.com/NixOS/cabal2nix/blob/master/update-nixpkgs.sh once per day. The new versions go to the `haskell-updates` branch and are merged from there to `master` manually, whenever someone thinks of doing it.

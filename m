From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript test are broken
Date: Sat, 08 Aug 2015 16:58:24 +0000
Message-ID: <9167.c129012699@nixpkgs.nixlore.dev>
In-Reply-To: <9167@nixpkgs.nixlore.dev>
References: <9167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9167#issuecomment-129012699
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you check the first line of `hackage-packages.nix` carefully, you'll find that it says: "DO NOT EDIT!".

Please add an appropriate override to `pkgs/development/haskell-modules/configuration-common.nix` instead.

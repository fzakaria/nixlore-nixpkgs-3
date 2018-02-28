From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix permanent redirct issues detected by Repology
Date: Wed, 28 Feb 2018 09:30:26 +0000
Message-ID: <36107.r99991979@nixpkgs.nixlore.dev>
In-Reply-To: <36107@nixpkgs.nixlore.dev>
References: <36107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36107#pullrequestreview-99991979
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please read the very first line of `pkgs/development/haskell-modules/hackage-packages.nix`. That is a *generated file* and any changes you make there manually will be lost during the next update.

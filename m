From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak Tensorflow Haskell bindings #2
Date: Fri, 17 Apr 2020 15:11:44 +0000
Message-ID: <85433.c615299986@nixpkgs.nixlore.dev>
In-Reply-To: <85433@nixpkgs.nixlore.dev>
References: <85433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85433#issuecomment-615299986
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you also might want to add all the proto-lens libraries to https://github.com/NixOS/nixpkgs/blob/bc138f407f9cc1206dd13aa233f2d870936e10bd/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2353 so that you don't have to keep bumping them in configuration-tensorflow.nix everytime a new release is made.

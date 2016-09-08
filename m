From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktags: remove bin/test
Date: Thu, 08 Sep 2016 15:04:16 +0000
Message-ID: <18403.c245627986@nixpkgs.nixlore.dev>
In-Reply-To: <18403@nixpkgs.nixlore.dev>
References: <18403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18403#issuecomment-245627986
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting this into `all-packages` was also my attempt to follow the example of how it's already done. `stack`, `darcs`, `cabal2nix`, and `pandoc` use this same pattern. Should those be changed as well?

From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build haskell callPackage results in `ghc: can't find a package database at`
Date: Sun, 09 Jun 2019 19:32:18 +0000
Message-ID: <62906.c500238831@nixpkgs.nixlore.dev>
In-Reply-To: <62906@nixpkgs.nixlore.dev>
References: <62906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62906#issuecomment-500238831
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a solution here: https://romanofskiat.wordpress.com/2019/02/07/ghc-cant-find-a-package-database/

`rm .ghc.environment.*`

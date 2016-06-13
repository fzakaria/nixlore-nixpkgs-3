From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_haskell.packages.ghc801.ghcWithPackages_failed_with_"called?= =?utf-8?q?_without_required_argument_=E2=80=98bin-package-db=E2=80=99"?=
Date: Mon, 13 Jun 2016 08:08:29 +0000
Message-ID: <16179.c225514266@nixpkgs.nixlore.dev>
In-Reply-To: <16179@nixpkgs.nixlore.dev>
References: <16179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16179#issuecomment-225514266
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 8.0.1 doesn't export `bin-package-db` any more. The package you're trying to build probably requires an update to support GHC 8.x.

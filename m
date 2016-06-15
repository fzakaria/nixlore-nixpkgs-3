From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_haskell.packages.ghc801.ghcWithPackages_failed_with_"called?= =?utf-8?q?_without_required_argument_=E2=80=98bin-package-db=E2=80=99"?=
Date: Wed, 15 Jun 2016 10:30:38 +0000
Message-ID: <16179.c226149360@nixpkgs.nixlore.dev>
In-Reply-To: <16179@nixpkgs.nixlore.dev>
References: <16179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16179#issuecomment-226149360
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no `bin-package-db` library for GHC 8.x. It doesn't exist. Binary package databases have been obsolete for quite a while now; the package database is just plain text files these days.

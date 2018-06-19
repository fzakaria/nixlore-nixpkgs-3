From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.pandoc-include-code doesn't build due to failed tests
Date: Tue, 19 Jun 2018 10:52:07 +0000
Message-ID: <42073.c398357741@nixpkgs.nixlore.dev>
In-Reply-To: <42073@nixpkgs.nixlore.dev>
References: <42073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42073#issuecomment-398357741
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like an error in `pandoc-include-code` rather than an error in nixpkgs. The files used in the test suite should be listed under `extra-source-files` in the cabal file.

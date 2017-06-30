From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-packages: ghc-syb-utils tests failing
Date: Fri, 30 Jun 2017 13:14:23 +0000
Message-ID: <26689.c312263886@nixpkgs.nixlore.dev>
In-Reply-To: <26689@nixpkgs.nixlore.dev>
References: <26689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26689#issuecomment-312263886
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sfultong, test-building these packages is no issue. In fact, we do compile `haskellPackages` at http://hydra.nixos.org/jobset/nixpkgs/haskell-updates before merging changes. The issue is not knowing whether a package builds or not, the issue is doing something about those 6,417 packages that we *know* not to compile.

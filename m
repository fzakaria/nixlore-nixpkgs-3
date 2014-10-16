From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Thu, 16 Oct 2014 18:28:24 +0000
Message-ID: <2689.c59407393@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-59407393
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley, `git-annex` refers to `fsnotify` at https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/haskell-packages.nix#L3181. These build errors come from the Yesod 1.4 update. Upstream is aware of them and has a fix in https://github.com/joeyh/git-annex/. The next release is going to remedy that issue.

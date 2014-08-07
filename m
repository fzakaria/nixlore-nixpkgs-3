From: "alpmestan" <alpmestan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Thu, 07 Aug 2014 06:36:46 +0000
Message-ID: <2689.c51436223@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-51436223
X-GitHub-Login: alpmestan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be working for me unfortunately. What do you mean by "wipe out", just `nix-env -e ghc ...` or also ditching `~/.ghc` ?

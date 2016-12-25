From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.rocksdb-haskell won't compile on OSX
Date: Sun, 25 Dec 2016 11:41:59 +0000
Message-ID: <21215.c269119104@nixpkgs.nixlore.dev>
In-Reply-To: <21215@nixpkgs.nixlore.dev>
References: <21215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21215#issuecomment-269119104
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/cabal2nix/commit/234191bf4d39ff8d9bc41411c51e909b765e251c prevents Hydra from building the package on anything other than Linux/x86_64. I wish I still knew why I made that change. There's no reference to a github issue, unfortunately.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell hosc
Date: Wed, 18 Mar 2015 10:12:38 +0000
Message-ID: <6864.c82870901@nixpkgs.nixlore.dev>
In-Reply-To: <6864@nixpkgs.nixlore.dev>
References: <6864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6864#issuecomment-82870901
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overrides from `pkgs/top-level/haskell-packages.nix` apply only to the old package set. Haskell NG's configuration lives in `pkgs/development/haskell-modules/configuration-*`, and those files lacked the necessary overrides, indeed.

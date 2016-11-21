From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange error when looking for ghcjs packages
Date: Mon, 21 Nov 2016 18:35:24 +0000
Message-ID: <20201.c262026424@nixpkgs.nixlore.dev>
In-Reply-To: <20201@nixpkgs.nixlore.dev>
References: <20201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20201#issuecomment-262026424
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s a bug in that particular version of `hackage-packages.nix` that is fixed on master.

Generally all packages from hackage are available for ghc/ghcjs, though some might fail. So just type in the package you want to install (same name as on hackage). If something doesn’t build, don’t hesitate to open an issue and mention me.

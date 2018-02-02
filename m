From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Statically link executables for haskell packages by default
Date: Fri, 02 Feb 2018 16:25:18 +0000
Message-ID: <29011.c362633337@nixpkgs.nixlore.dev>
In-Reply-To: <29011@nixpkgs.nixlore.dev>
References: <29011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29011#issuecomment-362633337
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough, GHC can no longer build the unit tests after shared library builds are disabled! Any attempt to compile a test suite fails, i.e. https://nix-cache.s3.amazonaws.com/log/52770n36s1b33bq3ywlml65adhh57nfw-QuickCheck-2.10.1.drv. 😕

From: "jaykru" <jaykru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add riscv-gnu-toolchain
Date: Wed, 24 Jul 2019 18:41:35 +0000
Message-ID: <65343.c514751660@nixpkgs.nixlore.dev>
In-Reply-To: <65343@nixpkgs.nixlore.dev>
References: <65343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65343#issuecomment-514751660
X-GitHub-Login: jaykru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the difference with e.g `pkgsCross.riscv64.buildPackages.gcc`, `pkgsCross.riscv64.buildPackages.binutils`, `newlib` or `newlibCross`?

Not sure. Could you point to some reading about those?

Unfortunately it seems that this derivation produces a broken ld anyway, so I will close for now and open a new PR if I manage to get it working and determine it would offer something different from the packages you mentioned above.

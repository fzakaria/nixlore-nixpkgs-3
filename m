From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Wed, 07 Aug 2019 15:54:55 +0000
Message-ID: <66277.c519159064@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-519159064
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Recent successful build](https://hydra.nixos.org/build/95455916#tabs-details) has output size 2040 MiB, so I guess 2 GiB is the limit, whereas x86_64-linux is still below 1.7 :woman_shrugging:

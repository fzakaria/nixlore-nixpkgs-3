From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openblas: 0.3.4 -> 0.3.5, rework a bit
Date: Sat, 02 Feb 2019 17:11:05 +0000
Message-ID: <53972.c459981602@nixpkgs.nixlore.dev>
In-Reply-To: <53972@nixpkgs.nixlore.dev>
References: <53972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53972#issuecomment-459981602
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit (1f046700) broke openblas build on aarch64-linux.  (I re-tried the commit itself and its parent.)  Error logs e.g. on Hydra: https://hydra.nixos.org/build/87629037

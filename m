From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures (generic + x86_64-linux)
Date: Wed, 14 Mar 2018 08:32:39 +0000
Message-ID: <36453.c372942247@nixpkgs.nixlore.dev>
In-Reply-To: <36453@nixpkgs.nixlore.dev>
References: <36453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36453#issuecomment-372942247
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All Haskell related evaluation and/or build errors are fixed. The only failing build that remains is `ihaskell`, which depends on some `qt` packages that don't compile: https://hydra.nixos.org/build/70876188. I don't know what do to about those, unfortunately.

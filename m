From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cuneiform fails to build on Nixos Unstable Small
Date: Wed, 08 Nov 2017 19:49:56 +0000
Message-ID: <31406.c342938163@nixpkgs.nixlore.dev>
In-Reply-To: <31406@nixpkgs.nixlore.dev>
References: <31406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31406#issuecomment-342938163
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /tmp/nix-build-libc++-4.0.1.drv-0/libcxx-4.0.1.src/include/__locale:39:22: fatal error: xlocale.h: No such file or directory

Sounds to me it failed on `libcxx` and this would be a duplicate of https://github.com/NixOS/nixpkgs/issues/31403

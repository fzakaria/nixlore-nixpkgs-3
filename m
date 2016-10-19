From: "forficate" <forficate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WeeChat fails to build on OS X
Date: Wed, 19 Oct 2016 14:05:06 +0000
Message-ID: <19684.c254822605@nixpkgs.nixlore.dev>
In-Reply-To: <19684@nixpkgs.nixlore.dev>
References: <19684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19684#issuecomment-254822605
X-GitHub-Login: forficate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know how to read the message, I was searching for `Undefined symbols for architecture x86_64`.

Searching for `res_9_init` I think it comes from `libresolv` on Darwin searching around.

I can see `libresolv` listed in `pkgs/os-specific/darwin/apple-source-releases/default.nix`, `pkgs/os-specific/darwin/apple-source-releases/libresolve/default.nix` and `pkgs/os-specific/darwin/apple-source-releases/Libsytem/default.nix` .

Only just started using nixpkgs so not sure how to pull it in to the Weechat derivation and test etc.

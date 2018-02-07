From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Wed, 07 Feb 2018 17:19:20 +0000
Message-ID: <34387.c363842859@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-363842859
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>However I still don't get why `nix` doesn't simply link `stdenv.shell` to `/bin/sh` -- it probably has something to do with bootstrapping?

On the Nix level, there is no guarantees there is a notion of stdenv

On the expression level, there is no way to change /bin

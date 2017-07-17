From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-0.5.1: Build fails
Date: Mon, 17 Jul 2017 06:08:37 +0000
Message-ID: <27438.c315674376@nixpkgs.nixlore.dev>
In-Reply-To: <27438@nixpkgs.nixlore.dev>
References: <27438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27438#issuecomment-315674376
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that hydra manages to build this package. It is available in the binary cache of the current (nixpkgs-17.09pre110532.50831d543d) state of the `nixpkgs-unstable` channel.

Maybe it’s related to sandboxing.

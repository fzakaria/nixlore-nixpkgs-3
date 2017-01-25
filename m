From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell with `jre` pulls `jdk`
Date: Wed, 25 Jan 2017 21:53:08 +0000
Message-ID: <22140.c275244568@nixpkgs.nixlore.dev>
In-Reply-To: <22140@nixpkgs.nixlore.dev>
References: <22140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22140#issuecomment-275244568
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus that seems like it would make it a build-time dependency but not a runtime one. Also in practice it seems to be a multi-output derivation so they're built at the same time.

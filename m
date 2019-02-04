From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffi: enable static build
Date: Mon, 04 Feb 2019 14:57:36 +0000
Message-ID: <55207.c460278912@nixpkgs.nixlore.dev>
In-Reply-To: <55207@nixpkgs.nixlore.dev>
References: <55207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55207#issuecomment-460278912
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this not work out of the box? We add --enable-static and --disable-shared for everything in static.nix:

https://github.com/NixOS/nixpkgs/blob/ca005338879b946d24621f2d08661cf3a539510d/pkgs/stdenv/adapters.nix#L56

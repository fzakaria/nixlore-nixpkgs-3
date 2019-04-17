From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] binutils, build-fhs-userenv: make use of ld fallback
Date: Wed, 17 Apr 2019 14:33:31 +0000
Message-ID: <59595.c484116026@nixpkgs.nixlore.dev>
In-Reply-To: <59595@nixpkgs.nixlore.dev>
References: <59595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59595#issuecomment-484116026
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is better, thanks! Could you make both files `ld-nix` or `nix-ld` so they match, and delete the old patches?

Longer term I would like to build a different dynamic loader for build FHS so the default one can truly use no config files.

From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.16 -> 1.37.34
Date: Sat, 17 Mar 2018 01:47:26 +0000
Message-ID: <35636.c373885516@nixpkgs.nixlore.dev>
In-Reply-To: <35636@nixpkgs.nixlore.dev>
References: <35636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35636#issuecomment-373885516
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm  @matthewbauer 

if you want to test my changes:

* source: https://github.com/qknight/nixpkgs/tree/emscripten-1.37.16-to-1.37.36
* command: nix-env -f default.nix -I nixpkgs=. -iA emscriptenPackages

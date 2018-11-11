From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-msgpack test fails when building on my machine due to encoding
Date: Sun, 11 Nov 2018 13:35:44 +0000
Message-ID: <50231.c437670739@nixpkgs.nixlore.dev>
In-Reply-To: <50231@nixpkgs.nixlore.dev>
References: <50231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50231#issuecomment-437670739
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Also the package in question already has this:

https://github.com/NixOS/nixpkgs/blob/54539972c4a8832765e75440e16d3475c145bef9/pkgs/development/python-modules/u-msgpack-python/default.nix#L18-L20

since your original commit in https://github.com/NixOS/nixpkgs/commit/bec479482014ad62df6ce6a2a8c3f7517db22647#diff-7530dfc8d434ca1b15be565c346a4a98R18

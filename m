From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: add support for altcoins, add litecoin, namecoin and dogecoin, add nixos module
Date: Sat, 14 Dec 2013 01:07:24 +0000
Message-ID: <1375.c30555957@nixpkgs.nixlore.dev>
In-Reply-To: <1375@nixpkgs.nixlore.dev>
References: <1375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1375#issuecomment-30555957
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's a good idea to leave bitcoin in `default.nix` and create `litecoin.nix` etc. 

Also, there's still some unnecessary duplication in the code for headless & non-headless builds

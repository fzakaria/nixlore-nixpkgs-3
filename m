From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell infra: Make sure packages get custom stdenv
Date: Tue, 22 Aug 2017 22:33:35 +0000
Message-ID: <28478.c324170427@nixpkgs.nixlore.dev>
In-Reply-To: <28478@nixpkgs.nixlore.dev>
References: <28478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28478#issuecomment-324170427
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Also consider

1. People do still write Haskell packages by hand

2. We could perhaps get rid of those 3 outer arguments in `haskell-packages.nix`, making there more obviously be one source of truth.

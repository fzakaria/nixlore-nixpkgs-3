From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mesa: 0.8.6 -> unstable-2019-12-09
Date: Mon, 16 Dec 2019 14:41:40 +0000
Message-ID: <75750.c566089821@nixpkgs.nixlore.dev>
In-Reply-To: <75750@nixpkgs.nixlore.dev>
References: <75750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75750#issuecomment-566089821
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short question on the side: Is there a way to directly test a library PR such as this using `nix-review`? Because with `nix-review`, I couldn't find a way to easily get a `nix-shell` for the `python` interpreter of `python37.withPackages(ps: ps.mesa)`. (Instead, I did it manually.)

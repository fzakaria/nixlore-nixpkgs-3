From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsCache: Fix cross-compilation, use nativeBuildInputs
Date: Sat, 08 Feb 2020 17:55:29 +0000
Message-ID: <73344.c583760699@nixpkgs.nixlore.dev>
In-Reply-To: <73344@nixpkgs.nixlore.dev>
References: <73344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73344#issuecomment-583760699
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something about `nativeBuildInputs` splicing being a derivation+callPackage thing, that is hurting us in the nixos module?

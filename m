From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heist haskell package: fixed missing test dependency
Date: Fri, 02 Dec 2016 07:56:08 +0000
Message-ID: <20832.c264395188@nixpkgs.nixlore.dev>
In-Reply-To: <20832@nixpkgs.nixlore.dev>
References: <20832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20832#issuecomment-264395188
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file is indeed generated, `configuration-common.nix` is the correct place to add overrides like this.
You can use the `overrideCabal` to override attributes like the testToolDepends.

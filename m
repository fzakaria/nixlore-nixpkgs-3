From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Thu, 07 Mar 2019 20:26:07 +0000
Message-ID: <56860.c470680701@nixpkgs.nixlore.dev>
In-Reply-To: <56860@nixpkgs.nixlore.dev>
References: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860#issuecomment-470680701
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And in principle, that's a really hard problem, since `shellFor` is designed to work for multiple packages.

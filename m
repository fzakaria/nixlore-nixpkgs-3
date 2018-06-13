From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: Use separate setup db in more cases
Date: Wed, 13 Jun 2018 15:44:40 +0000
Message-ID: <41932.c396985736@nixpkgs.nixlore.dev>
In-Reply-To: <41932@nixpkgs.nixlore.dev>
References: <41932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41932#issuecomment-396985736
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we just *always* use a separate db for setup? I'm not sure, but I don't think Cabal will give other components' build-depends to Setup.hs, so I don't think we'd be breaking anything by not providing them.

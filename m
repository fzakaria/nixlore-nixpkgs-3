From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: Passthru deriver
Date: Thu, 09 Aug 2018 18:07:21 +0000
Message-ID: <44356.c411846774@nixpkgs.nixlore.dev>
In-Reply-To: <44356@nixpkgs.nixlore.dev>
References: <44356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44356#issuecomment-411846774
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `deriver` too general a name? I could see that namespace being valuable for other derivation related things at some point. Maybe it should be `cabal2nixDeriver`?

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 15:59:05 +0000
Message-ID: <82920.c616646794@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-616646794
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jitsi definitely has some very weird quirks, which make building a NixOS module a bit more challenging.

IMHO, if the configuration structure has been battle-proofed to be composable enough to work with the various usecases, and there's sufficient testing infrastructure provided to ensure these don't break in the future, and people are actively maintaining and using it, I don't see a reason to not accept it.

I just want to avoid merging it prematurely. Changing some assumptions later on always comes with a lot of churn for both maintainers and users, so I'd rather prefer a module like this to have undergone some thorough review.

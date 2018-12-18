From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.megaparsec: disable tests on version 6.5
Date: Tue, 18 Dec 2018 18:44:00 +0000
Message-ID: <52451.c448326271@nixpkgs.nixlore.dev>
In-Reply-To: <52451@nixpkgs.nixlore.dev>
References: <52451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52451#issuecomment-448326271
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what happened but I guess somebody kicked Hydra at https://hydra.nixos.org/build/85949393/ ? The link to the log that's in my post no longer contains the error! Because the test failure has a message like "Randomized with seed xxx" I think the test only fails for some seeds. I'll close this in 24 hours if no one pipes up.

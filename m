From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Sat, 04 Aug 2018 03:49:19 +0000
Message-ID: <44439.c410420854@nixpkgs.nixlore.dev>
In-Reply-To: <44439@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-410420854
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any trick in mind to make it more palatable than a path full of `../` that will invariably change depending on the depth of the derivation? [The tests are already being put in an attrset for release](https://github.com/NixOS/nixpkgs/blob/cb4263a7a8a70af53aad181ad13c37485cab65e6/nixos/release.nix#L243-L421), maybe it could be reused or moved into a more reusable place?

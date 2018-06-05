From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add an additional dependency for home-assistant
Date: Tue, 05 Jun 2018 07:42:19 +0000
Message-ID: <41328.c394613342@nixpkgs.nixlore.dev>
In-Reply-To: <41328@nixpkgs.nixlore.dev>
References: <41328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41328#issuecomment-394613342
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I have seen changes in `component-packages.nix` that have looked like manual edits before, I don't know how it would been generated.

Hmm, that might be the case that it's not specifically a hue dependency, I just know that it showed up in my logs when trying to use hue so I assumed it to be needed by hue.

Then I guess it should be a dep for home-assistant overall instead of hue to be able to use the config entries thingy?

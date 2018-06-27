From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install any package: unexpected $undefined error
Date: Wed, 27 Jun 2018 15:18:07 +0000
Message-ID: <42642.c400712660@nixpkgs.nixlore.dev>
In-Reply-To: <42642@nixpkgs.nixlore.dev>
References: <42642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42642#issuecomment-400712660
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs has a "minimum version" but that's currently set to "1.11" apparently.

Not sure who to ping on this, so @NixOS/nix-core I suppose (sorry):
* Should this be `1.11.14` (which might not be the precise version needed)
* Should this be `2.0`?

Anyway sorry for the problems @smaret hopefully we'll get a)you in a working state soon and/or b)start producing a more reasonable error message when trying to use a much-too-old Nix on recent Nixpkgs.

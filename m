From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geolite-legacy: Switch to mirror with stable URLs.
Date: Wed, 02 Dec 2015 02:33:24 +0000
Message-ID: <11395.c161160121@nixpkgs.nixlore.dev>
In-Reply-To: <11395@nixpkgs.nixlore.dev>
References: <11395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11395#issuecomment-161160121
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh, nice. Thanks for the effort & hosting, @aszlig !

Two issues I see (magic `product` numbers & changing `version` to a very implementation-specific build ID) seem like symptoms of pushing Hydra into the mirroring business.

Could those mappings (file name -> `product`, date/`version` -> ID) not somehow be moved from here to the mirroring script?

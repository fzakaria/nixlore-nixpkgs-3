From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foundry: 1.8.6 -> 1.11.0
Date: Mon, 21 Dec 2026 15:43:40 +0000
Message-ID: <590855.c7917680377@nixpkgs.nixlore.dev>
In-Reply-To: <590855@nixpkgs.nixlore.dev>
References: <590855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590855#issuecomment-7917680377
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221154340.07UiR-fFme45SdlsIdaKaeD_jbXgg5roKpfFgmh5FB8@z>

Thanks for the suggestion! Instead of only a comment I added an update script: it runs `nix-update`, then takes the tempo rev from `Cargo.lock` and refreshes both identity file hashes. I also added myself as a maintainer.

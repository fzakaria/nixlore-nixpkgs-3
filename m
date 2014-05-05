From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLocalCabal: allow drvArgs in buildLocalCabalWithArgs
Date: Mon, 05 May 2014 21:22:57 +0000
Message-ID: <2529.c42241380@nixpkgs.nixlore.dev>
In-Reply-To: <2529@nixpkgs.nixlore.dev>
References: <2529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2529#issuecomment-42241380
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any derivation at all has a `drvArgs` attribute that corresponds to the argument passed to the `derivation` primitive. See https://github.com/NixOS/nix/blob/2c4affbaa88c8bfbee92093f0355b6e118fd5447/corepkgs/derivation.nix#L12

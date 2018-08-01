From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo: 0.4 -> 0.5
Date: Wed, 01 Aug 2018 08:48:52 +0000
Message-ID: <44273.c409500723@nixpkgs.nixlore.dev>
In-Reply-To: <44273@nixpkgs.nixlore.dev>
References: <44273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44273#issuecomment-409500723
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, thanks for catching this. Looks like the  `eval-release.nix` check doesn't provide aliases. Not sure if this is a bug or feature. Fixed in 26210f556af7e598eb10f14ebe4445a724e85c56 .

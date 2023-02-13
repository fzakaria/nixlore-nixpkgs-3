From: "NoelGisler" <NoelGisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-collect-garbage -d" should also cleanup boot entries
Date: Mon, 13 Feb 2023 16:32:32 +0000
Message-ID: <3542.c1428251596@nixpkgs.nixlore.dev>
In-Reply-To: <3542@nixpkgs.nixlore.dev>
References: <3542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3542#issuecomment-1428251596
X-GitHub-Login: NoelGisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it appears to me that it does clean up all the older generations _that it knows of_

if there's a entry it doesn't remember putting there, it just leaves it alone

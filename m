From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero: build with hidapi
Date: Mon, 10 Dec 2018 12:39:34 +0000
Message-ID: <51782.c445801491@nixpkgs.nixlore.dev>
In-Reply-To: <51782@nixpkgs.nixlore.dev>
References: <51782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51782#issuecomment-445801491
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thedavidmeister the easiest way would be `nix-shell -p nox --run 'nox-review pr 51782'`. It should build the package and print the store path of the result.

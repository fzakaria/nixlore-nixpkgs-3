From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recursive nix?
Date: Mon, 29 Oct 2018 15:29:28 +0000
Message-ID: <34284.c433955458@nixpkgs.nixlore.dev>
In-Reply-To: <34284@nixpkgs.nixlore.dev>
References: <34284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34284#issuecomment-433955458
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was no way to call `nix-instantiate` to get `builtins.storeDir` without first destroying the data about where the store dir actually is. :-)

Luckily I could rephrase the problem so I didn't need to know where the store is.

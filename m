From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elasticsearch-curator: 5.5.4 -> 5.6.0
Date: Wed, 05 Dec 2018 08:27:38 +0000
Message-ID: <51256.c444400147@nixpkgs.nixlore.dev>
In-Reply-To: <51256@nixpkgs.nixlore.dev>
References: <51256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51256#issuecomment-444400147
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh the `pythonPackages.certifi` upgrade contained in this PR causes lots of rebuilds. A bit too much for my machine. What do you think is the best way to test this? Maybe we should have a `python-updates` branch ala `haskell-updates` with an associated jobset on hydra.

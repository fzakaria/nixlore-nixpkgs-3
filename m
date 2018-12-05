From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensans-ttf: change source to salsa, rename to open-sans
Date: Wed, 05 Dec 2018 21:02:43 +0000
Message-ID: <51529.c444646614@nixpkgs.nixlore.dev>
In-Reply-To: <51529@nixpkgs.nixlore.dev>
References: <51529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51529#issuecomment-444646614
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally too. A quick diff between some TTF from Debian and the current archives' content from https://www.opensans.com/ shows it's the same files.
But I'd rather fetch from the Salsa tag. More stable over time I guess.

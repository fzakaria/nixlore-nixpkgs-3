From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build -A ignore overlays
Date: Mon, 26 Aug 2019 14:26:07 +0000
Message-ID: <67397.c524881801@nixpkgs.nixlore.dev>
In-Reply-To: <67397@nixpkgs.nixlore.dev>
References: <67397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67397#issuecomment-524881801
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--arg overlays []` should do the trick.

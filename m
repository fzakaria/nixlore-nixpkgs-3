From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.50.20 -> 3.6.8
Date: Fri, 25 Dec 2026 19:56:15 +0000
Message-ID: <607226.c8075116235@nixpkgs.nixlore.dev>
In-Reply-To: <607226@nixpkgs.nixlore.dev>
References: <607226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607226#issuecomment-8075116235
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225195615.U8DHJbDbpgAB1Mve43T9T4CPaGN-sWvv3yjoGZanMMo@z>

Hey, @sweenu , thanks for your work. I think a single MR should be good.
I've run `NIXPKGS_ALLOW_UNFREE=1 nix build .#n8n.tests --impure` and tests succeeded. However, you PR has conflicts with master branch (I suppose, it is release-notes).

One more thing - there is no AI disclosure in PR body

From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monero cannot connect to ledger s
Date: Sat, 23 Nov 2019 05:32:16 +0000
Message-ID: <73867.c557769066@nixpkgs.nixlore.dev>
In-Reply-To: <73867@nixpkgs.nixlore.dev>
References: <73867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73867#issuecomment-557769066
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer ok so... adding `hardware.ledger.enable = true` made it so ledger live could access it (which is an improvement) but i still get the same error for monero

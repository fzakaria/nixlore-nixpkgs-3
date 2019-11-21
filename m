From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monero cannot connect to ledger s
Date: Thu, 21 Nov 2019 16:53:04 +0000
Message-ID: <73867.c557174883@nixpkgs.nixlore.dev>
In-Reply-To: <73867@nixpkgs.nixlore.dev>
References: <73867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73867#issuecomment-557174883
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a regression or the first time you are trying the ledger + monero?

Also have you enabled the ledger module via `hardware.ledger.enable`? I updated the rules in ff066a107bbaf17808462d7d986ff43234c66535 but didn't think it would break anything.

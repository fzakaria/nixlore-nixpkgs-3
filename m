From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/supybot: switch to python3, enable systemd sandboxing, add option for installing plugins
Date: Tue, 17 Mar 2020 00:27:34 +0000
Message-ID: <79851.c599817855@nixpkgs.nixlore.dev>
In-Reply-To: <79851@nixpkgs.nixlore.dev>
References: <79851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79851#issuecomment-599817855
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I keep seeing "I would love to use `DynamicUser` but can't because it might break some specific undetermined workflow" arguments come up... My guess is that we'll see some patterns emerge and hopefully a unified solution to that problem will be presented in nixpkgs. So for now maybe just without `DynamicUser` unless you're overly compelled to add it.

Would be nice if someone familiar with this module could review.

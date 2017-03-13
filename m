From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell Packages: jailbreak strict-io
Date: Mon, 13 Mar 2017 14:19:22 +0000
Message-ID: <23836.c286120591@nixpkgs.nixlore.dev>
In-Reply-To: <23836@nixpkgs.nixlore.dev>
References: <23836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23836#issuecomment-286120591
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sadly GHC depends on sphinx, which is a python package.

Not sure if we reverting would help much, but go ahead if you think that's beneficial.

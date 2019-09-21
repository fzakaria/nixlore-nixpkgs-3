From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ledger_agent, trezor_agent and keepkey_agent packages
Date: Sat, 21 Sep 2019 06:14:55 +0000
Message-ID: <69153.c533771966@nixpkgs.nixlore.dev>
In-Reply-To: <69153@nixpkgs.nixlore.dev>
References: <69153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153#issuecomment-533771966
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll rephrase your suggestion to make sure I understood; is the aim to have a `pythonPackages.trezor_agent` define a single python package, that can be referenced in three top-level packages as follows?

That is correct.

> I don't have Trezor or Keepkey devices accessible right now, so I can't fully test those changes, but if that's what you were suggesting I can make that change and we can hold off on merging until we can test the change fully.

I think I can help with testing.

> Also, do you (and/or @np?) want to be added as a maintainer to these top-level packages? (I'm fine not being a maintainer too btw, depending on your preference, just put myself there in this PR to get things started.)

Sure, yes, please. More maintainers the better :)

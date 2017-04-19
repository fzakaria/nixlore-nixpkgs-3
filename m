From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: 52.0.2 -> 53.0, firefox-esr: 52.0.2esr -> 52.1.0esr [Critical security fixes]
Date: Wed, 19 Apr 2017 23:44:07 +0000
Message-ID: <25043.c295496389@nixpkgs.nixlore.dev>
In-Reply-To: <25043@nixpkgs.nixlore.dev>
References: <25043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25043#issuecomment-295496389
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got error `/tmp/nix-build-firefox-unwrapped-53.0.drv-0/firefox-53.0/extensions/spellcheck/hunspell/glue/mozHunspell.cpp:203:34: error: 'class Hunspell' has no member named 'get_dict_encoding'` while building `firefox`. Maybe `hunspell` need to be updated.

I cannot investigate it deeper until tomorrow or later. Please merge `firefox-bin` and `firefox-esr` first.

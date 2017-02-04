From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New packages: Hunspell dictionaries for English, Spanish, Italian and French.
Date: Sat, 04 Feb 2017 18:05:43 +0000
Message-ID: <5905.c277463557@nixpkgs.nixlore.dev>
In-Reply-To: <5905@nixpkgs.nixlore.dev>
References: <5905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5905#issuecomment-277463557
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed a few `hunspell` dictionaries and observed the following phenomenon: one of the dictionaries, `hunspell-dict-en-us-wordlist-2014.11.17`, was immediately picked up by *Evolution* e-mail client and by *gedit* text editor (and probably by everything else), but none of the other dictionaries that i installed was recognised.

What is going on?  Can other dictionaries be fixed to get recognised by the applications?  (If so, I might be ready to look into it.)

I also noticed that i have Hebrew spelling available even though there is no dictionary explicitly installed for it.  Strange.

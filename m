From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mozc, a Japanese input method from Google.
Date: Tue, 31 Mar 2015 14:58:15 +0000
Message-ID: <7104.c88120710@nixpkgs.nixlore.dev>
In-Reply-To: <7104@nixpkgs.nixlore.dev>
References: <7104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7104#issuecomment-88120710
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be good IMO to make a common configuration namespace for input methods: right now we have `config.uim` and `config.programs.ibus`. I suggest `i18n.ime`; willing to make a patch if it's a good idea.

P.S. Sorry for hijacking, it was a spontaneous idea upon seeing your configuration example. I guess this is better discussed somewhere else.

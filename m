From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Thu, 21 Dec 2017 07:53:04 +0000
Message-ID: <32866.c353282517@nixpkgs.nixlore.dev>
In-Reply-To: <32866@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#issuecomment-353282517
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added PR #32924 for a more suited speechd. ~~It's not yet tested with orca.~~
It makes Orca read out of the box. It defaulds to `espeak-ng` and takes the language from the user locale.

To try run: `orca -s` to get the settings dialog that supports screen reading. No other applications on my system seem to support the api. Gnome users might be more lucky.

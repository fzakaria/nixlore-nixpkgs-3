From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atheme: init at 7.2.10-r2
Date: Wed, 16 Oct 2019 22:46:08 +0000
Message-ID: <71247.c542922017@nixpkgs.nixlore.dev>
In-Reply-To: <71247@nixpkgs.nixlore.dev>
References: <71247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71247#issuecomment-542922017
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe also enable some features along the way.

```
  --with-pcre             Enable PCRE regular expression support
  --with-libidn           Compile with GNU libidn for SASL SCRAM-SHA support.
  --with-cracklib         Compile NickServ cracklib module for checking
                          password strength
  --enable-large-net      Enable large network support.
  --enable-contrib        Enable contrib modules.
  --enable-reproducible-builds
                          Enable reproducible builds.

```

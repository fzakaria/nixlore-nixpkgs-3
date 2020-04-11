From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glimpse: init at 0.1.2
Date: Sat, 11 Apr 2020 22:14:41 +0000
Message-ID: <81563.c612524186@nixpkgs.nixlore.dev>
In-Reply-To: <81563@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563#issuecomment-612524186
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after building it, I got a segfault, possibly related to this:

```
Glimpse-Warning: Bad interpreter referenced in interpreter file /nix/store/f30pn34ljwppl5bsrarszgdk4bly4p9b-glimpse-0.1.2/lib/glimpse/2.0/interpreters/pygimp.interp: python2

Glimpse-Warning: Bad binary format string in interpreter file /nix/store/f30pn34ljwppl5bsrarszgdk4bly4p9b-glimpse-0.1.2/lib/glimpse/2.0/interpreters/pygimp.interp

From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Thu, 19 Oct 2017 21:43:35 +0000
Message-ID: <29873.c338046609@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-338046609
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way might be to override these lines in the strongswan derivation so that you can have the file elsewhere: https://github.com/strongswan/strongswan/blob/master/src/charon-nm/Makefile.am#L26-L27

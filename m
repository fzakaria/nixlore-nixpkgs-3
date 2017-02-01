From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _module in json for options
Date: Wed, 01 Feb 2017 14:22:44 +0000
Message-ID: <22258.c276669203@nixpkgs.nixlore.dev>
In-Reply-To: <22258@nixpkgs.nixlore.dev>
References: <22258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22258#issuecomment-276669203
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An artifact of the NixOS module system. I don't know how fundamental it is, but @nbp can probably speak more authoritatively about it. Either way, I'd probably just avoid things like this by picking only the keys you expect in your config. Or perhaps it's possible to do more centrally, but I don't know if other things use it.

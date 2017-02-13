From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install cookie_extractor
Date: Mon, 13 Feb 2017 10:55:39 +0000
Message-ID: <22731.c279354468@nixpkgs.nixlore.dev>
In-Reply-To: <22731@nixpkgs.nixlore.dev>
References: <22731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22731#issuecomment-279354468
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it's a little more complicated on NixOS than just using the system gem out of the box. You'd either want to install ruby itself for your user (independently of nix; I'm not sure to what extent this is supported by ruby and to what extent it will work), or [package cookie_extractor with bundix](https://nixos.org/nixpkgs/manual/#sec-language-ruby) then install that.

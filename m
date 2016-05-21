From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken upstream tarballs in 15.09
Date: Sat, 21 May 2016 10:18:38 +0000
Message-ID: <11782.c220770136@nixpkgs.nixlore.dev>
In-Reply-To: <11782@nixpkgs.nixlore.dev>
References: <11782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11782#issuecomment-220770136
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like for exim only the most current release is kept at the [defined location](https://github.com/NixOS/nixpkgs/blob/136c35bccb5de99a3053e44d4e70d0e4e322dc1b/pkgs/servers/mail/exim/default.nix#L7), all other releases get moved to a [subdirectory called `old`](http://mirror.switch.ch/ftp/mirror/exim/exim/exim4/old). I'm not sure how to fix this besides keeping the package up-to-date.

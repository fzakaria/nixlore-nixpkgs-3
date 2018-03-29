From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nox-review broken with nix-shell --pure
Date: Thu, 29 Mar 2018 16:41:12 +0000
Message-ID: <37970.c377296658@nixpkgs.nixlore.dev>
In-Reply-To: <37970@nixpkgs.nixlore.dev>
References: <37970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37970#issuecomment-377296658
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It comes from Python's locale handling. I think it only happens on Python 3 though.

https://docs.python.org/3/library/locale.html

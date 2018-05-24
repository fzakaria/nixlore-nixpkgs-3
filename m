From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p qt5.qtbase drops files into my current directory
Date: Thu, 24 May 2018 12:08:50 +0000
Message-ID: <27174.c391690586@nixpkgs.nixlore.dev>
In-Reply-To: <27174@nixpkgs.nixlore.dev>
References: <27174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27174#issuecomment-391690586
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Does you hit problem again?

I thought so, but I guess it was just an old `__nix_qt5__` directory I encountered. (Can't tell anymore, because I've already deleted it).

I tried

    nix-shell -p kdiff3 --run kdiff3
as well as

    nix-shell -p kdiff3-qt5 --run kdiff3

and neither did produce a new `__nix_qt5__` directory in the current working dir. So I guess this issue can be closed?

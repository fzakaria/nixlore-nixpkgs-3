From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vterm` crashes Emacs if compiled with `imagemagick = unstable.imagemagickBig`
Date: Sat, 17 Aug 2019 02:35:10 +0000
Message-ID: <66295.c522197364@nixpkgs.nixlore.dev>
In-Reply-To: <66295@nixpkgs.nixlore.dev>
References: <66295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66295#issuecomment-522197364
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compiled with `imagemagick = pkgs.unstable.imagemagickBig;` and `CFLAGS = attrs.CFLAGS + " " + "-ggdb3 -O0";`, but then I ran `gdb emacs` and got `No executable file specified`. Where does Emacs put core dumps?

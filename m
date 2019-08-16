From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vterm` crashes Emacs if compiled with `imagemagick = unstable.imagemagickBig`
Date: Fri, 16 Aug 2019 20:49:51 +0000
Message-ID: <66295.c522146958@nixpkgs.nixlore.dev>
In-Reply-To: <66295@nixpkgs.nixlore.dev>
References: <66295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66295#issuecomment-522146958
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akermu No Emacs backtrace (since it crashes) and no errors in `~/.xsession`. I'll have to test it out with `gdb`. Anyone know how to compile Emacs with debug flags on NixOS?

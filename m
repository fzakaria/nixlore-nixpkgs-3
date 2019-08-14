From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vterm` crashes Emacs if compiled with `imagemagick = unstable.imagemagickBig`
Date: Wed, 14 Aug 2019 23:58:28 +0000
Message-ID: <66295.c521462364@nixpkgs.nixlore.dev>
In-Reply-To: <66295@nixpkgs.nixlore.dev>
References: <66295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66295#issuecomment-521462364
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have narrowed this down to `imagemagick`.

If you configure `emacs` with `imagemagick = pkgs.imagemagickBig`, `vterm` crashes Emacs.

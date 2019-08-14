From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vterm` crashes Emacs if compiled with `imagemagick = unstable.imagemagickBig`
Date: Wed, 14 Aug 2019 04:51:23 +0000
Message-ID: <66295.c521100544@nixpkgs.nixlore.dev>
In-Reply-To: <66295@nixpkgs.nixlore.dev>
References: <66295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66295#issuecomment-521100544
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just went and recompiled `unstable.emacs` with no overrides and `unstable.vterm` (the new name for `emacs-libvterm`). Still, **boom**, Emacs crashes immediately upon calling `(require 'vterm)`.

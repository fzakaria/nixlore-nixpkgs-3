From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.termonad: Add dontCheck and remove from dont-distribute-packages.
Date: Sun, 02 Sep 2018 16:14:10 +0000
Message-ID: <45690.c417941599@nixpkgs.nixlore.dev>
In-Reply-To: <45690@nixpkgs.nixlore.dev>
References: <45690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45690#issuecomment-417941599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45690&attempt_id=cea64f04-1e33-4628-a893-70c4804bd2a8)

Attempted: haskellPackages.termonad

Partial log (click to expand)
```
Using Parsec parser
Could not resolve symbol "gdk_pixbuf_format_get_type" in namespace "GdkPixbuf"
CallStack (from HasCallStack):
  error, called at lib/Data/GI/CodeGen/LibGIRepository.hs:167:8 in haskell-gi-0.21.4-3Fe7fSsnmru19tID8RcP1E:Data.GI.CodeGen.LibGIRepository
builder for '/nix/store/lvmbz96p15ky4q2i8i5r4mw8k7iqh3ya-gi-gdkpixbuf-2.0.16.drv' failed with exit code 1
cannot build derivation '/nix/store/2yf7548vasyimdh0mqy94c2knrl9x5hi-gi-gdk-3.0.16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/shkmcy2cwhsq22krmndd7aw1rs54s8m9-gi-gtk-3.0.24.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vkvp5470yff8jrk8f3lapdr448xlwjzw-gi-vte-2.91.19.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4z2jnn5gywldsambyi26flzpfswhmjmw-termonad-0.2.1.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/4z2jnn5gywldsambyi26flzpfswhmjmw-termonad-0.2.1.0.drv' failed
```

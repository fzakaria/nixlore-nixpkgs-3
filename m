From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Sun, 13 Sep 2015 09:55:30 +0000
Message-ID: <287.c139857338@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-139857338
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks again. Now patchelf went peekaboo on darwin:

```
patching script interpreter paths in /nix/store/g4xsn3aavz111g7235hs9dp891dkw9ba-texlive-core-big.bin-2015-xetex
/nix/store/wi3g7v6xq9i2wmlqhkpn1wrz8bi1imks-stdenv-darwin/setup: line 68: patchelf: command not found
/nix/store/wi3g7v6xq9i2wmlqhkpn1wrz8bi1imks-stdenv-darwin/setup: line 68: patchelf: command not found
builder for ‘/nix/store/mjnwl6mwi633i0mwqi9g2pfrii8g44bm-texlive-core-big.bin-2015.drv’ failed with exit code 127
cannot build derivation ‘/nix/store/krd3g3kigjs66ypqjk53x1l9dmsg817c-texlive-combined-2015.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ncybx8h3vndi9fbcq31ffhx6zc7bcl35-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ncybx8h3vndi9fbcq31ffhx6zc7bcl35-env.drv’ failed
```
